import QtQuick
import qs.Commons as Commons
import "BlueFerryModel.js" as BlueFerry

Item {
  id: root

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  // Translator handed to the JS models, with the shell's number formatting.
  readonly property var l10n: ({
    t: function(key, fallback) { return strings.t(key, fallback) },
    tn: function(key, count, fallback) { return strings.tn(key, count, fallback) },
    formatNumber: function(value, decimals) { return Commons.I18n.formatNumber(value, decimals) }
  })
  // Item.enabled is the explicit user opt-in. No discovery or activation while off.
  enabled: false
  property bool panelOpen: false
  property string helperPath: decodeURIComponent(Qt.resolvedUrl("bin/omalink-blueferry").toString().replace(/^file:\/\//, ""))
  property int generation: 0
  property int requestGeneration: -1
  property var snapshot: null
  property string failureCode: ""
  readonly property var endpoint: BlueFerry.endpoint()
  readonly property string backendOwner: snapshot ? snapshot.backendOwner : ""
  readonly property bool refreshing: statusRequest.running
  readonly property bool canReadHistory: enabled && panelOpen && !!snapshot && snapshot.canReadHistory && failureCode === ""
  readonly property string statusText: !enabled ? strings.t("blueFerryService.blueferryIsOffInOmaLink")
    : refreshing && !snapshot ? strings.t("blueFerryService.checkingBlueFerry")
    : failureCode !== "" ? BlueFerry.errorText(failureCode, l10n)
    : !snapshot ? strings.t("blueFerryService.openThePanelToCheckBlueFerry")
    : snapshot.connection === "ready" ? strings.t("blueFerryService.phoneMessageProfilesConnected")
    : snapshot.connection === "connecting" ? strings.t("blueFerryService.blueferryIsConnectingToThePhone")
    : snapshot.connection === "authorization-required" ? strings.t("blueFerryService.allowMessageAccessOnTheIPhoneInBlueFerrySetup")
    : snapshot.connection === "offline" ? strings.t("blueFerryService.phoneOfflineRetainedHistoryMayStillBeAvailable")
    : strings.t("blueFerryService.phoneConnectionIsUnknown")
  readonly property string storageText: !snapshot ? strings.t("blueFerryService.storageStatusIsUnavailable")
    : snapshot.storage === "locked" ? strings.t("blueFerryService.unlockTheDesktopWalletInBlueFerryToViewEncrypted")
    : snapshot.storage === "disabled" || snapshot.storagePolicy === "none" ? strings.t("blueFerryService.blueferryIsSetNotToRetainLocalHistory")
    : snapshot.storage === "error" ? strings.t("blueFerryService.blueferryCouldNotReadRetainedDataCheckItsStorage")
    : snapshot.storage !== "ready" ? strings.t("blueFerryService.blueferryStorageAvailabilityIsUnknown")
    : snapshot.storagePolicy === "encrypted" ? strings.t("blueFerryService.blueferryRetainsEncryptedHistoryOmaLinkKeepsThis")
    : snapshot.storagePolicy === "plaintext" ? strings.t("blueFerryService.blueferryRetainsUnencryptedHistoryOmaLinkKeepsTh")
    : strings.t("blueFerryService.blueferryStoragePolicyIsUnknown")

  onEnabledChanged: reset()
  onPanelOpenChanged: reset()
  Component.onCompleted: if (enabled && panelOpen) refresh()

  function reset() {
    generation++
    statusRequest.cancel()
    snapshot = null
    failureCode = ""
    if (enabled && panelOpen) Qt.callLater(refresh)
  }

  function refresh() {
    if (!enabled || !panelOpen || refreshing) return false
    requestGeneration = generation
    return statusRequest.start({version:1, operation:"status"})
  }

  ProviderRequest {
    id: statusRequest
    helperPath: root.helperPath
    l10n: root.l10n
    onFinished: function(transport) {
      if (!root.enabled || !root.panelOpen || root.requestGeneration !== root.generation) return
      var outcome = BlueFerry.result(transport, "status", "", l10n)
      if (!outcome.ok) {
        root.snapshot = null
        root.failureCode = outcome.code
        return
      }
      root.snapshot = outcome
      root.failureCode = ""
    }
  }
  Timer {
    interval: 30000
    repeat: true
    running: root.enabled && root.panelOpen
    onTriggered: root.refresh()
  }
}
