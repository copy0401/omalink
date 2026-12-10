function tr(i18n, key, fallback) {
  if (i18n && typeof i18n.t === "function") {
    var value = i18n.t(key, fallback)
    if (typeof value === "string" && value.length > 0) return value
  }
  return fallback
}

function validDeviceId(value) {
  return typeof value === "string" && /^[a-zA-Z0-9]{1,128}$/.test(value)
}

function localPath(value) {
  if (typeof value !== "string" || value.length > 16384 || !/^file:\/\/\/[^?#]*$/i.test(value)) return ""
  try {
    var path = decodeURIComponent(value.slice(7))
    if (path.charAt(0) !== "/" || path.slice(0, 2) === "//" || path.indexOf("\u0000") !== -1) return ""
    // UTF-8 byte count, matching the helper's filesystem bound.
    if (encodeURIComponent(path).replace(/%[0-9A-F]{2}/g, "x").length > 4096) return ""
    return path
  } catch (_) { return "" }
}

function selection(urls, i18n) {
  if (!Array.isArray(urls) || urls.length < 1 || urls.length > 32)
    return {ok:false, paths:[], error:tr(i18n, "fileShare.chooseCount", "Choose between 1 and 32 local files")}
  var paths = []
  for (var i = 0; i < urls.length; i++) {
    var path = localPath(String(urls[i]))
    if (!path) return {ok:false, paths:[], error:tr(i18n, "fileShare.localUrlsOnly", "Only local file URLs without a host, query or fragment can be shared")}
    if (paths.indexOf(path) !== -1) return {ok:false, paths:[], error:tr(i18n, "fileShare.duplicate", "A file was selected more than once")}
    paths.push(path)
  }
  return {ok:true, paths:paths, error:""}
}

function result(raw, exitCode, count, i18n) {
  var unknown = {state:"unconfirmed", text:tr(i18n, "fileShare.unknownOutcome", "File request outcome is unknown; check the phone before sending again")}
  if (typeof raw !== "string" || raw.length > 4096) return unknown
  try {
    var value = JSON.parse(raw)
    if (!value || typeof value !== "object" || value.count !== count || typeof value.code !== "string") return unknown
    if (exitCode === 0 && value.ok === true && value.state === "accepted" && value.code === "accepted")
      return {state:"accepted", text:tr(i18n, "fileShare.accepted",
        "File request accepted by KDE Connect; delivery is not verified")}
    // Only helper failures known to occur before dispatch are definite failures.
    var errors = {
      dependency:["fileShare.errorDependency", "A required file sharing tool is missing"],
      invalid_device:["fileShare.errorInvalidDevice", "Choose a valid phone"],
      file_count:["fileShare.errorFileCount", "Choose between 1 and 32 files"],
      invalid_path:["fileShare.errorInvalidPath", "Choose local files using valid absolute paths"],
      unreadable_file:["fileShare.errorUnreadableFile", "Every selected item must be a readable regular file"],
      duplicate_file:["fileShare.errorDuplicateFile", "A file was selected more than once"],
      invalid_size:["fileShare.errorInvalidSize", "Could not check a selected file's size"],
      size_limit:["fileShare.errorSizeLimit", "Choose no more than 8 GiB of files per request"],
      backend_unavailable:["fileShare.errorBackendUnavailable", "KDE Connect is unavailable; open phone setup"],
      status_unavailable:["fileShare.errorStatusUnavailable", "Could not check the phone connection"],
      unpaired:["fileShare.errorUnpaired", "Pair this phone before sharing files"],
      offline:["fileShare.errorOffline", "Connect this phone before sharing files"],
      share_unavailable:["fileShare.errorShareUnavailable", "Enable file sharing in KDE Connect on both devices"],
      backend_changed:["fileShare.errorBackendChanged", "KDE Connect restarted; refresh before sharing files"]
    }
    if ((exitCode === 1 || exitCode === 2) && value.ok === false && value.state === "failed" && Object.prototype.hasOwnProperty.call(errors, value.code))
      return {state:"failed", text:tr(i18n, errors[value.code][0], errors[value.code][1])}
    return unknown
  } catch (_) { return unknown }
}

if (typeof module !== "undefined") module.exports = {validDeviceId:validDeviceId, localPath:localPath, selection:selection, result:result}
