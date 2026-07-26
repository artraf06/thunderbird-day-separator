(function () {
  function oznacz() {
    let tree = document.getElementById("threadTree");
    if (!tree) return;
    let wiersze = tree.querySelectorAll("tbody tr");
    let poprzedni = null;
    for (let tr of wiersze) {
      tr.classList.remove("dzien-start");
      let label = tr.getAttribute("aria-label") || "";
      let m = label.match(/(\d{2}\.\d{2}\.\d{4})/);
      if (!m) continue;
      if (poprzedni !== null && m[1] !== poprzedni) {
        tr.classList.add("dzien-start");
      }
      poprzedni = m[1];
    }
  }

  window.addEventListener("load", function () {
    setTimeout(function () {
      let tree = document.getElementById("threadTree");
      if (!tree) return;
      oznacz();
      new MutationObserver(function () {
        clearTimeout(window._dzienTimer);
        window._dzienTimer = setTimeout(oznacz, 100);
      }).observe(tree, { childList: true, subtree: true, attributes: true });
    }, 3000);
  }, false);
})();
