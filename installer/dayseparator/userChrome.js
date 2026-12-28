(function () {
  const FLAGA_NAGLOWEK_GRUPY = 0x20000000; // MSG_VIEW_FLAG_DUMMY

  // Dzien wiadomosci z danego wiersza, np. "2026-11-28".
  // Data pochodzi z samej wiadomosci, a nie z tekstu na ekranie, wiec dziala
  // w kazdym jezyku i dla dzisiejszych maili (tam widac tylko godzine).
  function dzien(widok, indeks) {
    if (widok.getFlagsAt(indeks) & FLAGA_NAGLOWEK_GRUPY) return null;
    let d = new Date(widok.getMsgHdrAt(indeks).date / 1000);
    return d.getFullYear() + "-" + d.getMonth() + "-" + d.getDate();
  }

  function oznacz(tree) {
    let widok = window.gDBView;
    if (!widok) return;
    for (let tr of tree.querySelectorAll("tbody tr")) {
      let start = false;
      try {
        if (tr.index > 0) {
          let ten = dzien(widok, tr.index);
          let poprzedni = dzien(widok, tr.index - 1);
          start = ten !== null && poprzedni !== null && ten !== poprzedni;
        }
      } catch (e) {
        // wiersz wlasnie znika z listy - bez kreski
      }
      tr.classList.toggle("dzien-start", start);
    }
  }

  window.addEventListener("load", function () {
    let tree = document.getElementById("threadTree");
    if (!tree) return;
    let timer = null;
    // aria-label zmienia sie przy kazdym wypelnieniu wiersza. Nie obserwujemy
    // "class", bo sami ja zmieniamy i skrypt wywolywalby sie w kolko.
    new MutationObserver(function () {
      if (timer) return;
      timer = setTimeout(function () {
        timer = null;
        oznacz(tree);
      }, 50);
    }).observe(tree, {
      childList: true,
      subtree: true,
      attributes: true,
      attributeFilter: ["aria-label"],
    });
    oznacz(tree);
  }, { once: true });
})();
