// skip first line
try {
  let cmanifest = Services.dirsvc.get("UChrm", Ci.nsIFile);
  cmanifest.append("userChrome.js");
  if (cmanifest.exists()) {
    Services.obs.addObserver(function (win) {
      try {
        Services.scriptloader.loadSubScript(
          Services.io.newFileURI(cmanifest).spec, win);
      } catch (e) {
        Cu.reportError(e);
      }
    }, "chrome-document-global-created", false);
  } else {
    Cu.reportError("userChrome.js NIE ZNALEZIONY: " + cmanifest.path);
  }
} catch (e) {
  Cu.reportError("config.js blad: " + e);
}