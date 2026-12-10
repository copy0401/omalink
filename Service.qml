import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import "Model.js" as Model
import "NotificationPolicy.js" as NotificationPolicy
import "ProviderModel.js" as Providers

Item {
  id: root


  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }
  property var settings: ({})
  property bool panelOpen: false
  property bool installed: false
  property bool statusFailed: false
  property bool statusReady: false
  property bool refreshing: false
  property var devices: []
  property string backendVersion: ""
  property bool discoveryTruncated: false
  property double lastSuccessAt: 0
  property double clockNow: Date.now()
  property string diagnosticsText: ""
  property string diagnosticsStatus: ""
  readonly property bool diagnosticsBusy: diagnosticsProcess.running
  readonly property bool stale: lastSuccessAt > 0 && clockNow - lastSuccessAt > Math.max(60000, (panelOpen ? 3 : refreshIntervalSec) * 2000)
  readonly property string freshnessText: lastSuccessAt <= 0 ? strings.t("service.noSuccessfulRefreshYet")
    : (stale ? strings.t("service.outdatedLastChecked") : strings.t("service.lastChecked")).arg(Qt.formatTime(new Date(lastSuccessAt), "hh:mm:ss", Qt.locale(Commons.I18n.formatLocale)))
  readonly property string selectedDeviceId: Model.selectedDeviceId(devices, String(setting("selectedDeviceId", "")))
  readonly property var selectedEndpoint: Providers.kdeEndpoint(selectedDeviceId)
  readonly property string selectedEndpointKey: Providers.endpointKey(selectedEndpoint)
  readonly property var selectedDevice: Model.deviceById(devices, selectedDeviceId)
  readonly property string selectedDeviceName: selectedDevice ? selectedDevice.name
    : String(setting("selectedDeviceName", strings.t("service.selectedPhone"))).slice(0, 256)
  readonly property bool selectedDeviceReady: canUseDevice(selectedDeviceId)
  readonly property string statusText: !statusReady ? strings.t("service.checking")
    : statusFailed ? strings.t("service.couldNotRefreshPhoneStatusActionsPaused")
    : !installed ? strings.t("service.kdeConnectIsNotInstalled")
    : stale ? strings.t("service.phoneStatusIsOutdatedRefreshToUseActions")
    : selectedDeviceId !== "" ? selectedDeviceName + (selectedDeviceReady ? "" : " · " + connectionText(selectedDevice))
    : devices.length > 1 ? strings.t("service.chooseAPhoneBelow") : strings.t("service.noPhoneConnected")
  property string actionStatus: ""
  property string privateDestinationName: ""
  readonly property bool actionBusy: actionProcess.running || privateAction.running
  property string actionSuccess: ""
  // A refresh asked for while one runs, such as a notification arriving
  // mid-read. It runs as soon as the current one finishes instead of waiting
  // for the next timer tick.
  property bool refreshQueued: false
  signal selectionSuggested(string deviceId, string deviceName)
  // The watcher saw a new phone notification.
  signal phoneEvent()
  signal messageEvent(string deviceId)
  signal mfaCodeReceived(string code)

  readonly property int refreshIntervalSec: intSetting("refreshIntervalSec", 15, 5, 300)
  readonly property var notifySources: settings && settings["notifyApps"] !== undefined && settings["notifyApps"] !== null
    ? String(settings["notifyApps"]) : undefined
  // Message popups name the sender unless panel content is hidden, which keeps
  // them to the app name.
  readonly property bool panelContentHidden: settings && settings.panelContent !== undefined
    && String(settings.panelContent) !== "Show"
  readonly property string notifyPopups: String(setting("notifyPopups", "On")).toLowerCase() === "off" ? "off"
    : panelContentHidden ? "on" : "sender"
  readonly property var notifyRules: NotificationPolicy.normalizeRules(setting("notifyAppRules", null))
  readonly property string notifyRulesArgument: NotificationPolicy.helperArgument(notifyRules)
  readonly property bool mediaControls: String(setting("mediaControls", "On")).toLowerCase() !== "off"
  readonly property string pluginDir: Qt.resolvedUrl(".").toString().replace(/^file:\/\//, "").replace(/\/$/, "")
  readonly property string helperPath: pluginDir + "/bin/omalink"

  function withNotify(command) {
    return [helperPath, "--popups", notifyPopups].concat(
      notifySources !== undefined ? ["--notify-apps", notifySources] : [],
      notifyRulesArgument !== "" ? ["--notify-rules", notifyRulesArgument] : [], command.slice(1))
  }
  onNotifySourcesChanged: notificationPolicyChanged()
  onNotifyRulesArgumentChanged: notificationPolicyChanged()
  onNotifyPopupsChanged: restartWatcher()

  // A status read started under the old policy may still list a record the
  // new policy hides. Its result is discarded and read again. Quickshell may
  // report a run's output and exit in either order, so after an exit a new run
  // waits briefly for that output. A process that never started blocks nothing.
  property int statusGeneration: 0
  property bool statusOutputPending: false
  function notificationPolicyChanged() {
    statusGeneration++
    restartWatcher()
  }

  function notifyRulesFor(deviceId) {
    return NotificationPolicy.phoneRules(notifyRules, Providers.endpointKey(Providers.kdeEndpoint(deviceId)))
  }

  // The complete new rule set for settings, or null when a limit is reached.
  function notifyRulesWith(deviceId, key, state, label) {
    return NotificationPolicy.withRule(notifyRules, Providers.endpointKey(Providers.kdeEndpoint(deviceId)), key, state, label)
  }

  function notifyRulesWithout(deviceId) {
    return NotificationPolicy.withoutPhone(notifyRules, Providers.endpointKey(Providers.kdeEndpoint(deviceId)))
  }

  function restartWatcher() {
    watchProcess.running = false
    watchRestart.restart()
    refresh()
  }

  readonly property bool connected: installed && !statusFailed && !stale && devices.some(Model.deviceReady)

  function connectionText(device) {
    if (!device) return strings.t("service.offlineOrUnavailable")
    if (device.paired === false) return strings.t("service.pairingRequired")
    if (device.reachable === false) return strings.t("service.offline")
    return Model.deviceReady(device) ? strings.t("service.connected") : strings.t("service.connectionUnknown")
  }

  function setupText(device) {
    if (statusFailed) return strings.t("service.refreshTheConnectionBeforeUsingPhoneActions")
    if (stale) return strings.t("service.connectionInformationIsOutdatedRefreshToCheckThi")
    if (device && device.paired === false)
      return strings.t("service.openManageDevicesAndPairThisPhoneApproveTheReque")
    if (!device || device.reachable === false)
      return strings.t("service.openKDEConnectOnThePhoneAndConnectBothDevicesToT")
    if (!Model.deviceReady(device)) return strings.t("service.kdeConnectCouldNotConfirmPairingAndReachabilityR")
    return strings.t("service.taskAvailabilityComesFromKDEConnectPluginsPhoneP")
  }

  function canSelectDevice(deviceId) {
    return installed && !statusFailed && Model.deviceById(devices, deviceId) !== null
  }

  function canUseCapability(deviceId, capability) {
    return canUseDevice(deviceId) && Model.capabilityAvailable(Model.deviceById(devices, deviceId), capability)
  }

  function capabilityText(deviceId, capability) {
    if (statusFailed || stale) return strings.t("service.refreshConnection")
    var device = Model.deviceById(devices, deviceId)
    if (!Model.deviceReady(device)) return connectionText(device)
    var state = Model.capabilityState(device, capability)
    if (state === "available") return strings.t("service.availableThroughKDEConnect")
    if (state === "disabled") return strings.t("service.enableThisPluginInManageDevices")
    if (state === "unsupported") return strings.t("service.notSupportedByThisConnection")
    return strings.t("service.availabilityUnknownCheckKDEConnectOnBothDevices")
  }

  function loadDiagnostics() {
    if (diagnosticsProcess.running) return
    diagnosticsText = ""
    diagnosticsStatus = strings.t("service.checkingDiagnostics")
    diagnosticsProcess.running = true
  }

  function canUseDevice(deviceId) {
    return installed && !statusFailed && !stale && Model.deviceReady(Model.deviceById(devices, deviceId))
  }

  function actionTarget(deviceId, capability) {
    if (capability ? canUseCapability(deviceId, capability) : canUseDevice(deviceId)) return true
    actionStatus = capability && canUseDevice(deviceId) ? capabilityText(deviceId, capability)
      : strings.t("service.phoneUnavailableRefreshItsConnectionBeforeTrying")
    clearActionStatus.restart()
    return false
  }

  function setting(name, fallback) {
    var value = settings ? settings[name] : undefined
    return value === undefined || value === null ? fallback : value
  }

  function intSetting(name, fallback, min, max) {
    var value = parseInt(String(setting(name, fallback)), 10)
    if (!isFinite(value)) value = fallback
    return Math.max(min, Math.min(max, value))
  }

  function refresh() {
    if (statusProcess.running || statusOutputWait.running) {
      refreshQueued = true
      return
    }
    refreshQueued = false
    refreshing = true
    statusOutputPending = true
    statusProcess.generation = statusGeneration
    statusProcess.command = withNotify([helperPath, "status"])
    statusProcess.running = true
  }

  function runQueuedRefresh() {
    if (refreshQueued) Qt.callLater(refresh)
  }

  function applyStatus(raw) {
    var status = Model.parseStatus(raw)
    statusReady = true
    statusFailed = String(raw || "").trim() === "" || status.ok !== true
    if (status.schemaVersion === 1) installed = status.installed === true
    if (statusFailed) return
    devices = status.devices || []
    backendVersion = status.backend && status.backend.version ? status.backend.version : ""
    discoveryTruncated = status.discoveryTruncated === true
    lastSuccessAt = Date.now()
    clockNow = lastSuccessAt
    if (selectedDevice && (String(setting("selectedDeviceId", "")) !== selectedDeviceId
        || String(setting("selectedDeviceName", "")) !== selectedDevice.name))
      selectionSuggested(selectedDeviceId, selectedDevice.name)
  }

  function ring(deviceId) {
    if (actionBusy || !actionTarget(deviceId, "ring")) return
    actionStatus = strings.t("service.ringingPhone")
    actionSuccess = strings.t("service.ringRequestedFor").arg(Model.deviceById(devices, deviceId).name)
    actionProcess.command = [helperPath, "ring", String(deviceId)]
    actionProcess.running = true
  }

  function sendClipboard(deviceId) {
    if (actionBusy || !actionTarget(deviceId, "clipboard")) return
    actionStatus = strings.t("service.sendingClipboard")
    actionSuccess = strings.t("service.clipboardRequestSentTo").arg(Model.deviceById(devices, deviceId).name)
    actionProcess.command = [helperPath, "clipboard", String(deviceId)]
    actionProcess.running = true
  }

  function shareText(deviceId, value) {
    if (!value || actionBusy || !actionTarget(deviceId, "sharing")) return false
    actionStatus = strings.t("service.sendingToPhone")
    privateDestinationName = Model.deviceById(devices, deviceId).name
    clearActionStatus.stop()
    return privateAction.start({version:1, operation:"share", deviceId:String(deviceId), body:String(value)})
  }

  function dismissNotification(deviceId, notificationId) {
    dismissNotifications(deviceId, [notificationId])
  }

  function dismissNotifications(deviceId, notificationIds) {
    var ids = notificationIds.filter(function(id, index, all) {
      return /^[A-Za-z0-9_][A-Za-z0-9._:-]{0,127}$/.test(String(id)) && all.indexOf(id) === index
    }).slice(0, 25)
    if (ids.length === 0 || actionBusy || !actionTarget(deviceId, "notifications")) return
    actionStatus = strings.t("service.dismissingNotification")
    actionSuccess = strings.t("service.dismissalRequestedFor").arg(Model.deviceById(devices, deviceId).name)
    actionProcess.command = [helperPath, "dismiss", String(deviceId)].concat(ids)
    actionProcess.running = true
  }

  function dismissAllNotifications(deviceId) {
    if (actionBusy || !actionTarget(deviceId, "notifications")) return
    actionStatus = strings.t("service.clearingNotifications")
    actionSuccess = strings.t("service.notificationClearingRequestedFor").arg(Model.deviceById(devices, deviceId).name)
    actionProcess.command = withNotify([helperPath, "dismiss-all", String(deviceId)])
    actionProcess.running = true
  }

  function replyToNotification(deviceId, replyId, message) {
    if (!replyId || !message || actionBusy || !actionTarget(deviceId, "notifications")) return false
    actionStatus = strings.t("service.sendingReply")
    privateDestinationName = Model.deviceById(devices, deviceId).name
    clearActionStatus.stop()
    return privateAction.start({version:1, operation:"notify-reply", deviceId:String(deviceId), replyId:String(replyId), body:String(message)})
  }

  function openPairing() {
    if (installed) Quickshell.execDetached(["kdeconnect-app"])
  }

  // Media actions are fire-and-forget: the panel refreshes its media state on
  // the process exit and from its regular polling, so no status text needed.
  function mediaAction(deviceId, action) {
    if (!action || mediaProcess.running || !actionTarget(deviceId, "media")) return
    mediaProcess.command = [helperPath, "media-action", String(deviceId), String(action)]
    mediaProcess.running = true
  }

  function mediaVolume(deviceId, volume) {
    if (mediaProcess.running || !actionTarget(deviceId, "media")) return
    mediaProcess.command = [helperPath, "media-volume", String(deviceId), String(Math.round(Number(volume) || 0))]
    mediaProcess.running = true
  }

  function mediaSeek(deviceId, position) {
    if (mediaProcess.running || !actionTarget(deviceId, "media")) return
    mediaProcess.command = [helperPath, "media-seek", String(deviceId), String(Math.round(Number(position) || 0))]
    mediaProcess.running = true
  }

  Timer {
    interval: 5000
    repeat: true
    running: true
    onTriggered: root.clockNow = Date.now()
  }

  Process {
    id: diagnosticsProcess
    command: [root.helperPath, "diagnostics"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        var report = Model.parseDiagnostics(text)
        root.diagnosticsText = report ? JSON.stringify(report, null, 2) : ""
        root.diagnosticsStatus = report ? strings.t("service.selectAndCopyThisReportItExcludesPhoneNamesIDsAd")
          : strings.t("service.couldNotReadDiagnosticsTryAgain")
      }
    }
    onExited: function(exitCode) {
      if (exitCode !== 0) {
        root.diagnosticsText = ""
        root.diagnosticsStatus = strings.t("service.couldNotReadDiagnosticsTryAgain")
      }
    }
  }

  Timer {
    interval: (root.panelOpen ? 3 : root.refreshIntervalSec) * 1000
    repeat: true
    running: true
    triggeredOnStart: true
    onTriggered: root.refresh()
  }

  Timer {
    id: clearActionStatus
    interval: 2500
    repeat: false
    onTriggered: root.actionStatus = ""
  }

  Process {
    id: watchProcess
    command: root.withNotify([root.helperPath, "watch"])
    running: true
    stdout: SplitParser {
      onRead: function(line) {
        var event = String(line || "").trim()
        if (/^changed [A-Za-z0-9]{1,128}$/.test(event)) {
          root.messageEvent(event.slice(8))
          return
        }
        if (/^mfa [0-9]{4,8}$/.test(event)) {
          root.mfaCodeReceived(event.slice(4))
          return
        }
        if (!/^posted [A-Za-z0-9]{1,128} [A-Za-z0-9_][A-Za-z0-9._:-]{0,127}$/.test(event)) return
        root.refresh()
        root.phoneEvent()
      }
    }
    onExited: watchRestart.restart()
  }

  Timer {
    id: watchRestart
    interval: 5000
    repeat: false
    onTriggered: watchProcess.running = true
  }

  Process {
    id: statusProcess
    property int generation: -1
    readonly property bool current: generation === root.statusGeneration
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        root.statusOutputPending = false
        statusOutputWait.stop()
        if (statusProcess.current) root.applyStatus(text)
        else if (!statusProcess.running) Qt.callLater(root.refresh)
        if (!statusProcess.running) root.runQueuedRefresh()
      }
    }
    onExited: function(exitCode) {
      root.refreshing = false
      if (root.statusOutputPending) statusOutputWait.restart()
      else if (!statusProcess.current) Qt.callLater(root.refresh)
      else root.runQueuedRefresh()
      if (!statusProcess.current) return
      if (exitCode !== 0) {
        root.statusReady = true
        root.statusFailed = true
      }
    }
  }

  Timer {
    id: statusOutputWait
    interval: 1000
    onTriggered: {
      root.statusOutputPending = false
      if (!statusProcess.current) root.refresh()
      else root.runQueuedRefresh()
    }
  }

  PrivateRequest {
    id: privateAction
    helperPath: root.helperPath
    onFinished: function(outcome) {
      root.actionStatus = root.privateDestinationName + ": " + outcome.text
      if (outcome.state === "accepted") clearActionStatus.restart()
      root.refresh()
    }
  }

  Process {
    id: actionProcess
    onExited: function(exitCode) {
      root.actionStatus = exitCode === 0 ? root.actionSuccess : strings.t("service.actionFailed")
      clearActionStatus.restart()
      root.refresh()
    }
  }

  Process {
    id: mediaProcess
    onExited: root.refresh()
  }
}
