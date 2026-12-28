// skip first line
try {
  let dir = Services.dirsvc.get("CurProcD", Ci.nsIFile);
  dir.append("dayseparator");

  // --- CSS globalnie ---
  let cssFile = dir.clone();
  cssFile.append("userChrome.css");
  if (cssFile.exists()) {
    let sss = Cc["@mozilla.org/content/style-sheet-service;1"]
      .getService(Ci.nsIStyleSheetService);
    let uri = Services.io.newFileURI(cssFile);
    if (!sss.sheetRegistered(uri, sss.USER_SHEET)) {
      sss.loadAndRegisterSheet(uri, sss.USER_SHEET);
    }
  } else {
    Cu.reportError("Brak userChrome.css: " + cssFile.path);
  }

  // --- skrypt ---
  let jsFile = dir.clone();
  jsFile.append("userChrome.js");
  if (jsFile.exists()) {
    Services.obs.addObserver(function (win) {
      try {
        // Od Thunderbirda 155 (i 153.2 ESR) pliki z dysku wymagaja allowUnsafeURL
        Services.scriptloader.loadSubScriptWithOptions(
          Services.io.newFileURI(jsFile).spec,
          { target: win, allowUnsafeURL: true });
      } catch (e) {
        Cu.reportError(e);
      }
    }, "chrome-document-global-created", false);
  } else {
    Cu.reportError("Brak userChrome.js: " + jsFile.path);
  }
} catch (e) {
  Cu.reportError("config.js blad: " + e);
}
