// iLoader X site: menu, reveal on scroll, English / Italian, copy buttons,
// install links, the latest version and the phone's run. Written for iLoader X.
(() => {
  "use strict";
  const REPO = "iamgasgass/iLoaderX";
  const base = new URL(".", location.href).href;
  const SOURCE = base + "iloaderx.json";
  const IPA = `https://github.com/${REPO}/releases/latest/download/iLoaderX.ipa`;
  const TIPA = `https://github.com/${REPO}/releases/latest/download/iLoaderX.tipa`;
  const enc = encodeURIComponent;
  const $$ = (s, r = document) => Array.from(r.querySelectorAll(s));

  // ---- language -----------------------------------------------------------
  const IT = window.ILOADERX_IT || {};
  const originals = new Map();
  $$("[data-i18n]").forEach((el) => originals.set(el, el.innerHTML));
  let lang = "en";
  try { lang = localStorage.getItem("lang") || ""; } catch {}
  if (lang !== "en" && lang !== "it") lang = (navigator.language || "").toLowerCase().startsWith("it") ? "it" : "en";
  const t = (key, en) => (lang === "it" && IT[key]) || en;

  function applyLang() {
    document.documentElement.lang = lang;
    originals.forEach((en, el) => { el.innerHTML = lang === "it" && IT[el.dataset.i18n] ? IT[el.dataset.i18n] : en; });
    $$("[data-i18n-attr]").forEach((el) => {
      const [attr, key] = el.dataset.i18nAttr.split(":");
      if (!el.dataset.en) el.dataset.en = el.getAttribute(attr) || "";
      el.setAttribute(attr, t(key, el.dataset.en));
    });
    $$(".lang button").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.lang === lang)));
    showVersion();
    expiries();
  }

  // My apps on the phone: "Expires in 6 days — 15 Dec 2026", as the app writes it, counted from today.
  function expiries() {
    $$("[data-exp]").forEach((el) => {
      const days = Number(el.dataset.exp);
      const date = new Date(Date.now() + days * 864e5).toLocaleDateString(lang === "it" ? "it-IT" : "en-GB",
        { day: "numeric", month: "short", year: "numeric" });
      el.textContent = t("ph.exp", "Expires in %d days — %@").replace("%d", days).replace("%@", date);
    });
  }
  $$(".lang button").forEach((b) => b.addEventListener("click", () => {
    lang = b.dataset.lang;
    try { localStorage.setItem("lang", lang); } catch {}
    applyLang();
  }));

  // ---- menu ---------------------------------------------------------------
  const menu = document.querySelector(".nav-menu");
  const links = document.getElementById("navLinks");
  if (menu && links) {
    const set = (open) => { links.classList.toggle("open", open); menu.setAttribute("aria-expanded", String(open)); };
    menu.addEventListener("click", (e) => { e.stopPropagation(); set(!links.classList.contains("open")); });
    document.addEventListener("click", (e) => { if (!links.contains(e.target)) set(false); });
    document.addEventListener("keydown", (e) => { if (e.key === "Escape") set(false); });
    links.addEventListener("click", (e) => { if (e.target.closest("a")) set(false); });
  }
  const here = location.pathname.split("/").pop() || "index.html";
  $$(".nav-links a").forEach((a) => { if (a.getAttribute("href") === here) a.setAttribute("aria-current", "page"); });

  // ---- install links ------------------------------------------------------
  const hrefs = {
    sidestore: "sidestore://source?url=" + enc(SOURCE),
    altstore: "altstore://source?url=" + enc(SOURCE),
    livecontainer: "livecontainer://install?url=" + enc(IPA),
    trollstore: "apple-magnifier://install?url=" + enc(TIPA),
    ipa: IPA,
    tipa: TIPA,
    source: SOURCE,
  };
  $$("[data-href]").forEach((a) => { if (hrefs[a.dataset.href]) a.href = hrefs[a.dataset.href]; });
  $$("[data-text]").forEach((el) => { if (hrefs[el.dataset.text]) el.textContent = hrefs[el.dataset.text]; });

  // ---- copy ---------------------------------------------------------------
  $$("[data-copy]").forEach((btn) => btn.addEventListener("click", async () => {
    const target = btn.dataset.copy ? document.getElementById(btn.dataset.copy)
      : btn.closest(".cmd") ? btn.closest(".cmd").querySelector("code") : btn.previousElementSibling;
    const text = target ? target.textContent.trim() : "";
    try { await navigator.clipboard.writeText(text); } catch {
      const r = document.createRange(); r.selectNodeContents(target);
      const s = getSelection(); s.removeAllRanges(); s.addRange(r);
      try { document.execCommand("copy"); } catch {}
    }
    // A pill with an icon keeps it: only its label changes.
    const holder = btn.querySelector("span") || btn;
    const label = holder.textContent;
    holder.textContent = t("copied", "Copied"); btn.classList.add("done");
    setTimeout(() => { holder.textContent = label; btn.classList.remove("done"); }, 1500);
  }));

  // "Add to Clash Meta": no link opens it (it registers no clashmeta scheme, and
  // clash:// opens Clash Mi), so the profile's address is copied, then its
  // steps are shown. A refused copy still gets there: the steps have the link.
  $$("[data-copy-link]").forEach((a) => a.addEventListener("click", async (e) => {
    e.preventDefault();
    const holder = a.querySelector("span"), label = holder.textContent;
    try {
      await navigator.clipboard.writeText(a.dataset.copyLink);
      holder.textContent = t("copied", "Copied");
      await new Promise((r) => setTimeout(r, 600));
    } catch {}
    holder.textContent = label;
    location.href = a.href;
  }));

  // ---- install guide: terms gate, and the page's own device -----------------
  // The steps stay dimmed and inert until the terms are accepted, as on
  // sideinstaller.net; the tick is remembered on this device.
  const tos = document.getElementById("tosCheck");
  const flow = document.getElementById("flow");
  if (tos && flow) {
    try { tos.checked = localStorage.getItem("tosAccepted") === "1"; } catch {}
    const sync = () => {
      const off = !tos.checked;
      flow.classList.toggle("is-locked", off);
      flow.setAttribute("aria-disabled", String(off));
      if ("inert" in flow) flow.inert = off;
      try { localStorage.setItem("tosAccepted", tos.checked ? "1" : "0"); } catch {}
    };
    tos.addEventListener("change", sync);
    sync();
  }
  // Anything that isn't an iPhone or iPad gets the QR code for this page.
  const handoff = document.getElementById("handoff");
  if (handoff) {
    const appleTouch = /iPhone|iPad|iPod/.test(navigator.userAgent)
      || (navigator.platform === "MacIntel" && navigator.maxTouchPoints > 1);
    handoff.hidden = appleTouch;
  }

  // ---- Shortcuts: a pill shows its card; swiping the cards moves the pill ----
  const sccards = document.getElementById("sccards");
  const sctabs = $$(".sctabs [data-sc]");
  if (sccards && sctabs.length) {
    const still = matchMedia("(prefers-reduced-motion: reduce)").matches;
    const select = (name) => {
      sctabs.forEach((b) => b.setAttribute("aria-selected", String(b.dataset.sc === name)));
      const tab = sctabs.find((b) => b.dataset.sc === name);
      if (tab) tab.scrollIntoView({ block: "nearest", inline: "nearest" });
    };
    let picking = false, settle;
    sctabs.forEach((b) => b.addEventListener("click", () => {
      const card = sccards.querySelector(`.shortcut[data-sc="${b.dataset.sc}"]`);
      if (!card) return;
      select(b.dataset.sc);
      picking = true;
      clearTimeout(settle);
      settle = setTimeout(() => { picking = false; }, 700);
      sccards.scrollTo({ left: card.offsetLeft - parseFloat(getComputedStyle(sccards).paddingLeft), behavior: still ? "auto" : "smooth" });
    }));
    let frame = 0;
    sccards.addEventListener("scroll", () => {
      if (picking || frame) return;
      frame = requestAnimationFrame(() => {
        frame = 0;
        const cards = [...sccards.querySelectorAll(".shortcut")];
        const at = sccards.scrollLeft + parseFloat(getComputedStyle(sccards).paddingLeft);
        // At the end the last card counts, though it can't reach the start.
        const end = sccards.scrollLeft + sccards.clientWidth >= sccards.scrollWidth - 2;
        let best = cards[0];
        for (const c of cards) if (Math.abs(c.offsetLeft - at) < Math.abs(best.offsetLeft - at)) best = c;
        select(end ? cards[cards.length - 1].dataset.sc : best.dataset.sc);
      });
    }, { passive: true });
  }

  // ---- version ------------------------------------------------------------
  let version = null; // null: loading, "": none
  let updated = "";
  function showVersion() {
    $$("[data-version-line]").forEach((el) => {
      el.textContent = version
        ? t("version", "Version") + " " + version + (updated ? " · " + t("updated", "Updated") + " " + updated : "")
        : version === "" ? t("noRelease", "No release yet") : "…";
    });
    $$("[data-version]").forEach((el) => {
      el.textContent = version ? t("version", "Version") + " " + version : version === "" ? t("noRelease", "No release yet") : "…";
    });
  }
  fetch(`https://api.github.com/repos/${REPO}/releases/latest`, { headers: { Accept: "application/vnd.github+json" } })
    .then((r) => (r.ok ? r.json() : Promise.reject()))
    .then((r) => { version = String(r.tag_name || "").replace(/^v/i, ""); })
    .catch(() => fetch(SOURCE).then((r) => r.json()).then((s) => { version = s.apps[0].version || ""; }).catch(() => { version = ""; }))
    .finally(() => {
      // The date of the newest version on the source, as the page's "Updated".
      fetch(SOURCE).then((r) => r.json()).then((src) => {
        const v = (src.apps && src.apps[0] && src.apps[0].versions || [])[0];
        if (v && v.date) updated = String(v.date).slice(0, 10);
      }).catch(() => {}).finally(showVersion);
      showVersion();
    });

  // ---- install page tabs --------------------------------------------------
  const tabs = $$("[role=tab]");
  function openTab(id, push) {
    tabs.forEach((b) => {
      const on = b.getAttribute("aria-controls") === id;
      b.setAttribute("aria-selected", String(on));
      const panel = document.getElementById(b.getAttribute("aria-controls"));
      if (panel) panel.hidden = !on;
    });
    if (push) history.replaceState(null, "", "#" + id);
  }
  tabs.forEach((b) => b.addEventListener("click", () => openTab(b.getAttribute("aria-controls"), true)));
  if (tabs.length) {
    const wanted = location.hash.slice(1);
    openTab(tabs.some((b) => b.getAttribute("aria-controls") === wanted) ? wanted : tabs[0].getAttribute("aria-controls"), false);
  }
  // A link inside the page to another tab (data-tab-link, href="#id") opens it.
  document.addEventListener("click", (e) => {
    const a = e.target.closest && e.target.closest("a[data-tab-link]");
    if (!a) return;
    const id = (a.getAttribute("href") || "").slice(1);
    if (!tabs.some((b) => b.getAttribute("aria-controls") === id)) return;
    e.preventDefault();
    openTab(id, true);
    const bar = tabs[0] && tabs[0].parentElement;
    if (bar) bar.scrollIntoView({ behavior: "smooth", block: "start" });
  });
  // A link to a question opens it.
  const q = location.hash && document.getElementById(location.hash.slice(1));
  if (q && q.tagName === "DETAILS") q.open = true;

  // ---- reveal -------------------------------------------------------------
  const io = "IntersectionObserver" in window ? new IntersectionObserver((entries) => {
    entries.forEach((e) => { if (e.isIntersecting) { e.target.classList.add("in"); io.unobserve(e.target); } });
  }, { rootMargin: "0px 0px -8% 0px" }) : null;
  $$("[data-reveal]").forEach((el) => (io ? io.observe(el) : el.classList.add("in")));

  // How it works: the step in the middle of the screen lights up.
  const steps = $$(".steps.live > li");
  if (steps.length && "IntersectionObserver" in window) {
    const so = new IntersectionObserver((entries) => entries.forEach((e) => {
      if (e.isIntersecting) { steps.forEach((s) => s.classList.toggle("on", s === e.target)); }
    }), { rootMargin: "-45% 0px -45% 0px" });
    steps.forEach((s) => so.observe(s));
  }

  // ---- the phone's run ----------------------------------------------------
  // Install plays a run (7 s), then My apps shows what it installed (4 s), and again.
  const pct = document.querySelector(".ph-run-head span");
  const stepEl = document.querySelector(".ph-step");
  const bar = document.querySelector(".ph-bar i");
  const ph = document.querySelector(".ph");
  const phTabs = $$(".ph-tabs > span");
  if (pct && stepEl && bar && ph && !matchMedia("(prefers-reduced-motion: reduce)").matches) {
    const names = [
      ["ph.s1", "Connecting through Loopback"], ["ph.s2", "Signing in"], ["ph.s3", "Pairing this iPhone"],
      ["ph.s4", "Downloading SideStore"], ["ph.s5", "Signing"], ["ph.s6", "Installing"], ["ph.s7", "Done"],
    ];
    const start = performance.now();
    let shown = null;
    const tick = (now) => {
      const at = (now - start) % 11000;
      const apps = at >= 7000;
      if (apps !== shown) {
        shown = apps;
        ph.classList.toggle("on-apps", apps);
        phTabs.forEach((s, i) => s.classList.toggle("on", i === (apps ? 1 : 0)));
      }
      const p = Math.min(1, at / 5600);
      const eased = p < .5 ? 2 * p * p : 1 - Math.pow(-2 * p + 2, 2) / 2;
      pct.textContent = Math.round(eased * 100) + "%";
      bar.style.width = (eased * 100) + "%";
      const [key, en] = names[Math.min(names.length - 1, Math.floor(eased * (names.length - 1) + .001))];
      stepEl.textContent = t(key, en);
      requestAnimationFrame(tick);
    };
    requestAnimationFrame(tick);
  }

  applyLang();
})();
