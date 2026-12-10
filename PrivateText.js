function tr(i18n, key, fallback) {
  if (i18n && typeof i18n.t === "function") {
    var value = i18n.t(key, fallback)
    if (typeof value === "string" && value.length > 0) return value
  }
  return fallback
}

function byteLength(value) {
  try { return encodeURIComponent(value).replace(/%[0-9A-F]{2}/g, "x").length }
  catch (_) { return Infinity }
}

function serialize(request) {
  if (!request || typeof request.body !== "string" || request.body.indexOf("\u0000") !== -1
      || byteLength(request.body) < 1 || byteLength(request.body) > 8192) return ""
  try {
    var text = JSON.stringify(request)
    return byteLength(text) <= 65536 ? text : ""
  } catch (_) { return "" }
}

function outcome(raw, exitCode, i18n) {
  var uncertain = {state:"unconfirmed", code:"dispatch_unconfirmed",
    text:tr(i18n, "privateText.unknownOutcome", "Request outcome is unknown; check the phone before sending again")}
  if (typeof raw !== "string" || raw.length > 4096) return uncertain
  try {
    var value = JSON.parse(raw)
    if (!value || value.version !== 1) return uncertain
    if (exitCode === 0 && value.ok === true && value.state === "accepted" && value.code === "accepted")
      return {state:"accepted", code:"accepted", text:tr(i18n, "privateText.accepted",
        "Request accepted by KDE Connect; delivery is not verified")}
    var errors = {
      invalid_request:["privateText.errorInvalidRequest", "The request could not be submitted"],
      invalid_device:["privateText.errorInvalidDevice", "Choose a valid phone"],
      invalid_body:["privateText.errorInvalidBody", "Use between 1 and 8192 bytes of text without NUL characters"],
      invalid_destination:["privateText.errorInvalidDestination", "Choose a valid recipient"],
      invalid_thread:["privateText.errorInvalidThread", "Choose a valid conversation"],
      invalid_reply:["privateText.errorInvalidReply", "This notification cannot be replied to"],
      dependency:["privateText.errorDependency", "Install python-dbus to send text and messages"],
      unpaired:["privateText.errorUnpaired", "Pair this phone before sending"],
      offline:["privateText.errorOffline", "Connect this phone before sending"],
      capability_unavailable:["privateText.errorCapabilityUnavailable", "Enable this feature in KDE Connect on both devices"],
      backend_changed:["privateText.errorBackendChanged", "KDE Connect restarted; refresh before sending"],
      backend_unavailable:["privateText.errorBackendUnavailable", "Could not submit the request; check KDE Connect and refresh"]
    }
    if (exitCode === 1 && value.ok === false && value.state === "not-submitted"
        && Object.prototype.hasOwnProperty.call(errors, value.code))
      return {state:"not-submitted", code:value.code, text:tr(i18n, errors[value.code][0], errors[value.code][1])}
  } catch (_) {}
  return uncertain
}

if (typeof module !== "undefined") module.exports = {byteLength:byteLength, serialize:serialize, outcome:outcome}
