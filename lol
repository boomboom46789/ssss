<script type="text/plain" id="sova-src-mod">
    /* ══ MODERATION: Ban Center (Roblox Ban API), ban log posted by the bot, leave of absence (LOA) ══ */
    (function () {
      Object.assign(ICONS, {
        "gavel": ["o", "<path d=\"M13 10l7.383 7.418c.823 .82 .823 2.148 0 2.967a2.11 2.11 0 0 1 -2.976 0l-7.407 -7.385\"/><path d=\"M6 9l4 4\"/><path d=\"M13 10l-4 -4\"/><path d=\"M3 21h7\"/><path d=\"M6.793 15.793l-3.586 -3.586a1 1 0 0 1 0 -1.414l2.293 -2.293l.5 .5l3 -3l-.5 -.5l2.293 -2.293a1 1 0 0 1 1.414 0l3.586 3.586a1 1 0 0 1 0 1.414l-2.293 2.293l-.5 -.5l-3 3l.5 .5l-2.293 2.293a1 1 0 0 1 -1.414 0z\"/>"],
        "beach": ["o", "<path d=\"M17.553 16.75a7.5 7.5 0 0 0 -10.606 0\"/><path d=\"M18 3.804a6 6 0 0 0 -8.196 2.196l10.392 6a6 6 0 0 0 -2.196 -8.196z\"/><path d=\"M16.732 10c1.658 -2.87 2.225 -5.644 1.268 -6.196c-.957 -.552 -3.075 1.326 -4.732 4.196\"/><path d=\"M15 9l-3 5.196\"/><path d=\"M3 19.25a2.4 2.4 0 0 1 1 -.25a2.4 2.4 0 0 1 2 1a2.4 2.4 0 0 0 2 1a2.4 2.4 0 0 0 2 -1a2.4 2.4 0 0 1 2 -1a2.4 2.4 0 0 1 2 1a2.4 2.4 0 0 0 2 1a2.4 2.4 0 0 0 2 -1a2.4 2.4 0 0 1 2 -1a2.4 2.4 0 0 1 1 .25\"/>"],
        "copy": ["o", "<path d=\"M7 7m0 2.667a2.667 2.667 0 0 1 2.667 -2.667h8.666a2.667 2.667 0 0 1 2.667 2.667v8.666a2.667 2.667 0 0 1 -2.667 2.667h-8.666a2.667 2.667 0 0 1 -2.667 -2.667z\"/><path d=\"M4.012 16.737a2.005 2.005 0 0 1 -1.012 -1.737v-10c0 -1.1 .9 -2 2 -2h10c.75 0 1.158 .385 1.5 1\"/>"],
        "list-details": ["o", "<path d=\"M13 5h8\"/><path d=\"M13 9h5\"/><path d=\"M13 15h8\"/><path d=\"M13 19h5\"/><path d=\"M3 4m0 1a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v4a1 1 0 0 1 -1 1h-4a1 1 0 0 1 -1 -1z\"/><path d=\"M3 14m0 1a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v4a1 1 0 0 1 -1 1h-4a1 1 0 0 1 -1 -1z\"/>"],
        "user-search": ["o", "<path d=\"M8 7a4 4 0 1 0 8 0a4 4 0 0 0 -8 0\"/><path d=\"M6 21v-2a4 4 0 0 1 4 -4h1.5\"/><path d=\"M18 18m-3 0a3 3 0 1 0 6 0a3 3 0 1 0 -6 0\"/><path d=\"M20.2 20.2l1.8 1.8\"/>"]
      });
      const css = document.createElement("style");
      css.textContent = `
        .bc-grid { display: grid; grid-template-columns: minmax(0, 1fr) 380px; gap: 18px; align-items: start; }
        .bc-seg { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 8px; }
        .bc-seg button { display: grid; gap: 2px; text-align: left; padding: 12px 14px; border-radius: 12px; border: 1px solid var(--line); background: var(--panel-2); color: var(--text); font: inherit; cursor: pointer; }
        .bc-seg button b { font-size: 14.5px; } .bc-seg button small { font-size: 12px; color: var(--muted); }
        .bc-seg button.on { border-color: var(--accent, #ff8a1f); background: rgba(255, 138, 31, .12); }
        .bc-seg button[data-a="Ban"].on { border-color: #e5484d; background: rgba(229, 72, 77, .12); }
        .bc-seg button[data-a="Unban"].on { border-color: #3fc679; background: rgba(63, 198, 121, .1); }
        .bc-chips { display: flex; flex-wrap: wrap; gap: 6px; }
        .bc-chips button { border: 1px solid var(--line); background: var(--panel-2); color: var(--text); border-radius: 999px; padding: 6px 12px; font: inherit; font-size: 13px; font-weight: 600; cursor: pointer; }
        .bc-chips button.on { border-color: var(--accent, #ff8a1f); background: rgba(255, 138, 31, .14); }
        .bc-row { display: flex; gap: 8px; align-items: center; } .bc-row input { flex: 1; min-width: 0; }
        .bc-form input[type=text], .bc-form input[type=number], .bc-form textarea, .bc-form select { width: 100%; }
        .bc-check { display: flex; gap: 10px; align-items: flex-start; padding: 10px 12px; border: 1px solid var(--line); border-radius: 10px; cursor: pointer; font-size: 13.5px; }
        .bc-check input { margin-top: 3px; width: auto; flex: none; } .bc-check small { display: block; color: var(--muted); font-size: 12.5px; }
        .bc-who { display: flex; gap: 12px; align-items: center; padding: 12px; border-radius: 12px; background: var(--panel-2); border: 1px solid var(--line); }
        .bc-who img { width: 52px; height: 52px; border-radius: 50%; background: var(--panel-3); flex: none; }
        .bc-who b { display: block; font-size: 15px; } .bc-who small { color: var(--muted); font-size: 12.5px; }
        .bc-pill { display: inline-flex; align-items: center; gap: 5px; padding: 3px 9px; border-radius: 999px; font-size: 11.5px; font-weight: 800; border: 1px solid var(--line); color: var(--muted); white-space: nowrap; }
        .bc-pill.Ban { color: #ff8589; border-color: rgba(229, 72, 77, .5); } .bc-pill.Tban { color: #ffb15c; border-color: rgba(255, 138, 31, .5); }
        .bc-pill.Warning { color: #ffc154; border-color: rgba(255, 193, 84, .45); } .bc-pill.Unban, .bc-pill.ok { color: #5fdc94; border-color: rgba(63, 198, 121, .45); }
        .bc-pill.bad { color: #ff8589; border-color: rgba(229, 72, 77, .5); }
        .bc-sum { display: grid; gap: 8px; font-size: 13.5px; } .bc-sum div { display: flex; justify-content: space-between; gap: 12px; } .bc-sum span { color: var(--muted); } .bc-sum b { text-align: right; overflow-wrap: anywhere; }
        .bc-note { display: flex; gap: 8px; padding: 10px 12px; border-radius: 10px; font-size: 13px; line-height: 1.5; background: rgba(255, 193, 84, .08); border: 1px solid rgba(255, 193, 84, .3); color: #ffdc9c; }
        .bc-note.ok { background: rgba(63, 198, 121, .08); border-color: rgba(63, 198, 121, .3); color: #a6ecc3; }
        .bc-note .ti { flex: none; font-size: 18px; margin-top: 1px; }
        .bc-two { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; } @media (max-width: 640px) { .bc-two { grid-template-columns: 1fr; } }
        .bc-result { border-color: rgba(63, 198, 121, .45); margin-bottom: 16px; } .bc-done { display: grid; gap: 8px; margin: 12px 0; }
        .bc-done-row { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; padding: 10px 12px; border-radius: 12px; background: var(--panel-2); border: 1px solid var(--line); }
        .bc-done-row img { width: 36px; height: 36px; border-radius: 50%; background: var(--panel-3); flex: none; } .bc-done-row b { display: block; } .bc-done-row small { color: var(--muted); font-size: 12.5px; }
        @media (min-width: 981px) { .bc-grid > .gd-stack { position: sticky; top: 76px; align-self: start; } }
        .st-wrap { display: grid; gap: 14px; min-width: 0; }
        .st-strip { display: flex; gap: 8px; overflow-x: auto; padding: 2px 2px 8px; scroll-snap-type: x proximity; -webkit-overflow-scrolling: touch; scrollbar-width: thin; }
        .st-chip { position: relative; flex: none; scroll-snap-align: start; min-width: 148px; max-width: 220px; text-align: left; display: grid; gap: 2px; padding: 10px 14px; border-radius: 12px; border: 1px solid var(--line); background: var(--panel); color: var(--text); cursor: pointer; font: inherit; }
        .st-chip b { font-size: 14px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; padding-right: 18px; } .st-chip small { color: var(--muted); font-size: 12px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .st-chip.on { border-color: var(--accent, #ff8a1f); background: var(--panel-2); } .st-chip:hover { border-color: var(--line-dark); } .st-chip.on:hover { border-color: var(--accent, #ff8a1f); }
        .st-star { position: absolute; top: 10px; right: 10px; font-size: 14px; color: #5fdc94; }
        .bc-log { width: 100%; min-height: 190px; font: 13px/1.55 ui-monospace, Consolas, monospace; resize: vertical; }
        .bc-list { display: grid; gap: 10px; }
        .bc-item { background: var(--panel); border: 1px solid var(--line); border-radius: 12px; padding: 14px 16px; display: grid; gap: 8px; }
        .bc-item-top { display: flex; gap: 8px 10px; align-items: center; flex-wrap: wrap; } .bc-item-top b { font-size: 15px; } .bc-item-top .grow { flex: 1; }
        .bc-item p { margin: 0; font-size: 13.5px; color: var(--text); overflow-wrap: anywhere; } .bc-item small { color: var(--muted); font-size: 12.5px; overflow-wrap: anywhere; }
        .bc-item button { padding: 6px 10px; font-size: 12.5px; }
        .bc-tiles { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 10px; }
        .bc-tile { background: var(--panel); border: 1px solid var(--line); border-radius: 12px; padding: 12px 14px; } .bc-tile .l { font-size: 12.5px; color: var(--muted); font-weight: 700; } .bc-tile .n { font-size: 24px; font-weight: 900; }
        .bc-filter { display: flex; gap: 8px; flex-wrap: wrap; } .bc-filter input { flex: 1; min-width: 180px; }
        .bc-game { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr) auto auto; gap: 8px; margin-bottom: 8px; }
        .bc-steps { margin: 0; padding-left: 20px; font-size: 13.5px; line-height: 1.7; color: var(--text); } .bc-steps code { font-size: 12.5px; background: var(--panel-3); padding: 1px 6px; border-radius: 5px; }
        .bc-std.one { grid-template-columns: minmax(0, 1fr); } .bc-top { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1.15fr); gap: 14px; align-items: start; } @media (max-width: 900px) { .bc-top { grid-template-columns: minmax(0, 1fr); } }
        .bc-sub { margin: 12px 0 8px; font-size: 12.5px; font-weight: 800; letter-spacing: .05em; text-transform: uppercase; color: var(--muted); display: flex; gap: 6px; align-items: center; } .bc-sub small { text-transform: none; letter-spacing: 0; font-weight: 600; }
        .bc-pchips { display: flex; flex-wrap: wrap; gap: 8px; } .bc-pchip { display: inline-flex; gap: 9px; align-items: center; border: 1px solid var(--line); background: var(--panel-2); color: inherit; border-radius: 12px; padding: 6px 12px 6px 6px; cursor: pointer; font: inherit; text-align: left; } .bc-pchip.on { border-color: #ffb15c; background: rgba(255,138,31,.12); }
        .bc-pchip img { width: 30px; height: 30px; border-radius: 50%; background: var(--panel-3); } .bc-pchip b { display: block; font-size: 13.5px; } .bc-pchip small { display: block; font-size: 11.5px; color: var(--muted); }
        .bc-big { display: flex; gap: 12px; align-items: center; margin-top: 14px; } .bc-big b { display: block; font-size: 16px; margin-bottom: 4px; } .bc-bigstars i { font-style: normal; font-size: 30px; color: #4a4540; margin-right: 2px; } .bc-bigstars i.on { color: #ffc154; }
        .bc-live { display: flex; gap: 10px; align-items: center; margin-top: 12px; padding: 10px 12px; border-radius: 12px; border: 1px solid var(--line); } .bc-live .ti { font-size: 24px; } .bc-live b { display: block; font-size: 14px; } .bc-live small { color: var(--muted); font-size: 12px; }
        .bc-live.ok { border-color: rgba(47,210,111,.4); background: rgba(47,210,111,.08); } .bc-live.ok .ti { color: #4fe08a; } .bc-live.bad { border-color: rgba(229,83,75,.5); background: rgba(229,83,75,.1); } .bc-live.bad .ti { color: #ff8f88; }
        .bc-watch.on { border-color: #ffc154; color: #ffc154; } .bc-ptabs { margin: 2px 0; }
        .bc-tl { display: grid; gap: 4px; } .bc-tli { display: flex; gap: 12px; align-items: flex-start; padding: 8px 0; border-bottom: 1px solid var(--line); } .bc-tli:last-child { border-bottom: 0; } .bc-tli .t b { display: block; font-size: 14px; font-weight: 600; overflow-wrap: anywhere; } .bc-tli .t small { color: var(--muted); font-size: 12px; }
        .bc-tlic { width: 32px; height: 32px; border-radius: 50%; display: grid; place-items: center; background: var(--panel-3); flex: none; } .bc-tlic.ok { color: #4fe08a; } .bc-tlic.warn { color: #ffc154; } .bc-tlic.bad { color: #ff8f88; }
        .bc-std { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 10px; }
        .bc-sc { border: 1px solid var(--line); border-radius: 12px; padding: 12px 14px; background: var(--panel-2); display: grid; gap: 6px; align-content: start; }
        .bc-sc.on { border-color: rgba(255, 193, 84, .55); background: rgba(255, 193, 84, .07); }
        .bc-sc h4 { margin: 0; font-size: 14.5px; display: flex; gap: 8px; align-items: center; } .bc-sc h4 .ti { color: #ffc154; font-size: 19px; } .bc-sc:not(.on) h4 .ti { color: var(--muted); }
        .bc-sc p { margin: 0; font-size: 12.5px; color: var(--muted); }
        .bc-ck { display: flex; gap: 8px; align-items: flex-start; font-size: 13px; line-height: 1.4; } .bc-ck .ti { flex: none; font-size: 16px; margin-top: 1px; } .bc-ck.ok .ti { color: #5fdc94; } .bc-ck.no .ti { color: #ff8589; }
        .bc-ck small { display: block; color: var(--muted); font-size: 12px; }
        .bc-stars button { background: none; border: 0; padding: 2px; cursor: pointer; font-size: 26px; line-height: 1; color: var(--muted); } .bc-stars button.on { color: #ffc154; }
        .bc-two { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 14px; }
        .bc-li2 { display: flex; gap: 8px; align-items: flex-start; padding: 8px 0; border-top: 1px solid var(--line); font-size: 13px; } .bc-li2:first-child { border-top: 0; } .bc-li2 .t { flex: 1; min-width: 0; overflow-wrap: anywhere; } .bc-li2 small { display: block; color: var(--muted); font-size: 12px; }
        @media (max-width: 980px) { .bc-std, .bc-two { grid-template-columns: 1fr; } }
        @media (max-width: 980px) { .bc-grid { grid-template-columns: 1fr; } }
        @media (max-width: 640px) { .bc-seg { grid-template-columns: 1fr 1fr; } .bc-tiles { grid-template-columns: 1fr 1fr; } .bc-game { grid-template-columns: 1fr 1fr; } }`;
      document.head.appendChild(css);

      const navItem = document.createElement("button");
      navItem.className = "nav-item"; navItem.dataset.view = "mod"; navItem.id = "navMod";
      navItem.innerHTML = `<i class="ti ti-gavel"></i><span>Players & Safety</span>`;
      navItem.addEventListener("click", () => showAppView("mod"));
      const foot = document.querySelector(".sidenav-foot");
      foot.parentNode.insertBefore(navItem, foot);
      const view = document.createElement("main");
      view.className = "page hidden"; view.id = "modView";
      view.innerHTML = `
        <div class="gd-head">
          <div><h1>Players & Safety</h1><p>Ban, unban and check players. Every action is logged and posted by the bot. Leave requests are here too.</p></div>
          <div class="gd-tabs" id="bcTabs"></div>
        </div>
        <div id="bcBody"><div class="gd-empty"><i class="ti ti-refresh"></i>Loading...</div></div>`;
      document.querySelector(".shell-main").appendChild(view);

      const REASONS = ["Exploiting / cheating", "Harassment", "Inappropriate content", "Scamming", "Bypassing the chat filter", "Alt of a banned player", "Glitch abuse"];
      const DAYS = [1, 3, 7, 14, 30];
      const md = { data: null, tab: "ban", f: { player: "", action: "Tban", days: 3, reason: "", note: "", proof: "", alts: false, games: null }, found: null, last: null, q: "", fa: "", mine: false, lv: { role: "", duration: "", returnDate: "", reason: "" }, ext: null, cs: null, csAt: 0, csErr: "", csVal: "", csAuto: false, codeOk: false, code: "", st: { data: null, sel: "", sub: "who", busy: false, loading: false } };
      const $m = id => document.getElementById(id);
      const esc = s => String(s == null ? "" : s).replace(/[&<>"']/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
      const toast = (m, t) => showToast(esc(m), t || "ok");
      const when = iso => iso ? new Date(iso).toLocaleString("en-US", { day: "numeric", month: "short", year: "numeric", hour: "2-digit", minute: "2-digit" }) : "";
      async function call(path, body, btn) {
        if (btn) { btn.disabled = true; btn.classList.add("btn-loading"); }
        try {
          const res = await apiFetch(path, body ? { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) } : {});
          const d = await res.json();
          if (!res.ok) throw new Error(d.error || "Request failed");
          return d;
        } finally { if (btn && btn.isConnected) { btn.disabled = false; btn.classList.remove("btn-loading"); } }
      }
      function copy(text, btn) {
        const done = () => { if (btn) { const s = btn.querySelector("span"); if (s) { const old = s.textContent; s.textContent = "Copied"; setTimeout(() => { s.textContent = old; }, 1400); } } };
        try { navigator.clipboard.writeText(text).then(done, () => fallback()); } catch (_) { fallback(); }
        function fallback() { const t = document.createElement("textarea"); t.value = text; document.body.appendChild(t); t.select(); try { document.execCommand("copy"); done(); } catch (_) { /* no clipboard */ } t.remove(); }
      }
      const actLabel = f => f.action === "Ban" ? "Permanent ban" : f.action === "Tban" ? `Temporary ban, ${f.days || "?"} day${Number(f.days) === 1 ? "" : "s"}` : f.action === "Warning" ? `Warning ban, ${md.data.warnDays} day` : "Unban";
      const lim = () => (md.data && md.data.limits) || { tier: "", maxDays: 3650, cooldownSec: 0, maxTargets: 1, cooldownLeft: 0 };
      const targetsOf = v => { const seen = {}, out = []; String(v || "").split(/[\s,;]+/).forEach(x => { const k = x.toLowerCase(); if (x && !seen[k]) { seen[k] = 1; out.push(x); } }); return out; };
      const limitsText = () => { const l = lim(); return `${l.tier} limits: Tban up to ${l.maxDays >= 3650 ? "any number of" : l.maxDays} days · ${l.maxTargets} player${l.maxTargets === 1 ? "" : "s"} at a time · ${l.cooldownSec ? l.cooldownSec + " seconds between bans" : "no wait between bans"}`; };
      const pickedGames = () => { const g = md.data.games; return md.f.games ? g.filter(x => md.f.games.includes(x.id)) : g; };

      /* ── Ban Center ── */
      function whoHtml() {
        const p = md.found;
        if (!p) return "";
        const c = p.counts, live = p.live.filter(x => x.known && x.active);
        return `<div class="bc-who"><img alt="" src="/public/avatar?id=${esc(p.player.id)}&img=1" onerror="this.style.visibility='hidden'">
          <div style="min-width:0;flex:1"><b>${esc(p.player.displayName || p.player.name)}</b><small>@${esc(p.player.name)} · ID ${esc(p.player.id)}${p.player.created ? " · joined " + esc(new Date(p.player.created).getFullYear()) : ""}</small>
            <div class="bc-chips" style="margin-top:6px">${p.standard ? `<span class="bc-pill ${p.standard.verdict === "Safe player" ? "ok" : p.standard.verdict === "High risk" ? "bad" : p.standard.verdict === "Watch" ? "Warning" : ""}" title="Safe, Trust and Community Star: a star needs every check to pass.">${esc(p.standard.verdict)} · ${p.standard.count} / 3 stars</span>` : ""}${p.star ? `<span class="bc-pill" title="Safety Star: 5 is a clean record in HopeStar games. A warning costs half a star, a temporary ban one, a permanent ban two." style="color:#ffc154;border-color:rgba(255,193,84,.5)">Safety Star ${p.star} / 5</span>` : ""}<span class="bc-pill Ban">${c.ban} ban</span><span class="bc-pill Tban">${c.tban} tban</span><span class="bc-pill Warning">${c.warning} warning</span><span class="bc-pill Unban">${c.unban} unban</span>
            ${live.length ? `<span class="bc-pill bad">Banned now in ${esc(live.map(x => x.game).join(", "))}</span>` : p.live.some(x => x.known) ? `<span class="bc-pill ok">Not banned now</span>` : ""}</div></div></div>`;
      }
      function sumHtml() {
        const f = md.f, d = md.data, games = pickedGames();
        const ch = f.action === "Unban" ? d.logOn.unban : f.action === "Ban" ? d.logOn.ban : d.logOn.tban;
        const send = d.robloxReady && games.length;
        return `<div class="bc-sum">
            <div><span>${targetsOf(f.player).length > 1 ? "Players" : "Player"}</span><b>${esc(targetsOf(f.player).length > 1 ? targetsOf(f.player).join(", ") : md.found ? md.found.player.name : (f.player || "-"))}</b></div>
            <div><span>Action</span><b>${esc(actLabel(f))}</b></div>
            <div><span>Game</span><b>${esc(games.map(g => g.name).join(", ") || "-")}</b></div>
            ${f.action === "Unban" ? "" : `<div><span>Alt accounts</span><b>${f.alts ? "Also banned" : "Not included"}</b></div>`}
            <div><span>Reason</span><b>${esc(f.reason || "-")}</b></div></div>
          <div class="bc-note ${send ? "ok" : ""}" style="margin-top:12px"><i class="ti ti-${send ? "circle-check" : "alert-circle"}"></i><span>${send ? "SOVA sends this to Roblox right away. The player is removed from the game and cannot join." : d.games.length ? "The Roblox Ban API key is not set yet. SOVA only writes the log; do the ban in the game." : "No game is set up yet. SOVA only writes the log; do the ban in the game."}</span></div>
          <div class="bc-note ${ch && d.botConnected ? "ok" : ""}" style="margin-top:8px"><i class="ti ti-brand-discord"></i><span>${ch && d.botConnected ? "The bot posts the log in the Discord channel set for this action." : "No Discord log for this action yet. A HighRank picks the channel in Settings."}</span></div>`;
      }
      /* After a ban: one card at the top with everyone just banned and a log the staff member copies into the report. */
      const lastEntries = () => (md.lastAll && md.lastAll.length ? md.lastAll : md.last ? [md.last] : []);
      const lastText = () => lastEntries().map(e => e.text).join("\n\n");
      function resultHtml() {
        const L = lastEntries();
        if (!L.length) return "";
        const bad = L.filter(e => /^(Failed|Not sent)/.test(e.roblox || "") || /Failed:/.test(e.roblox || ""));
        return `<div class="gd-card bc-result" id="bcResult">
          <div class="gd-card-head"><div><div class="gd-card-title"><i class="ti ti-circle-check" style="color:#5fdc94"></i> ${L[0].action === "Unban" ? "Unban done" : "Ban done"}: ${L.length} player${L.length === 1 ? "" : "s"}</div>
            <div class="gd-card-desc">${bad.length ? "Roblox did not accept every ban. Check the red line, then use Retry in the Ban log or ban in the game." : "SOVA sent it to Roblox and wrote the log."} Copy the log below and paste it into your report.</div></div>
            <button type="button" class="secondary-button" data-bcdone><i class="ti ti-plus"></i><span>${L[0].action === "Unban" ? "Unban" : "Ban"} another</span></button></div>
          <div class="bc-done">${L.map(e => `<div class="bc-done-row"><img alt="" src="/public/avatar?id=${esc(e.robloxId)}&img=1" onerror="this.style.visibility='hidden'">
            <div style="min-width:0;flex:1"><b>${esc(e.username)}</b><small>ID ${esc(e.robloxId)} · ${esc(e.game || "-")}</small></div>
            <span class="bc-pill ${esc(e.action)}">${esc(e.label)}</span>
            <span class="bc-pill ${/Failed|Not sent/.test(e.roblox || "") ? "bad" : "ok"}" title="${esc(e.roblox)}">${/Failed|Not sent/.test(e.roblox || "") ? "Not applied" : "Applied"}</span></div>`).join("")}</div>
          <textarea class="bc-log" readonly id="bcLast" rows="${Math.min(14, 6 + L.length * 5)}">${esc(lastText())}</textarea>
          <div class="bc-row" style="margin-top:10px;flex-wrap:wrap"><button type="button" class="primary-button" data-copy-last style="flex:1;justify-content:center"><i class="ti ti-copy"></i><span>Copy log</span></button>
            <button type="button" class="secondary-button" data-copy-ids style="flex:1;justify-content:center"><i class="ti ti-id"></i><span>Copy ${L.length === 1 ? "Roblox ID" : "Roblox IDs"}</span></button></div></div>`;
      }
      /* ── Ban Center code: the bot DMs a 6-digit code (one per person, new every day). It is asked each time this page is opened. ── */
      const needCode = () => Boolean(md.data && md.data.codeOn && !md.codeOk);
      async function loadCodeStatus() {
        if (md.csBusy) return; md.csBusy = true;
        try {
          md.cs = await call("/api/mod/code/status", {}); md.csAt = Date.now();
          if (md.cs.on && md.cs.linked && md.cs.botOn && !md.cs.sent && !md.csAuto) { md.csAuto = true; md.csBusy = false; return sendCode(null, true); }
        } catch (err) { md.cs = { on: true, error: err.message }; md.csAt = Date.now(); }
        md.csBusy = false; if (md.tab === "ban") render();
      }
      async function sendCode(btn, auto) {
        try { await call("/api/mod/code/send", {}, btn); md.csErr = ""; toast(auto ? "Your code was sent to your Discord DMs." : "A new code was sent to your Discord DMs."); }
        catch (err) { md.csErr = err.message; if (!auto) toast(err.message, "error"); }
        try { md.cs = await call("/api/mod/code/status", {}); md.csAt = Date.now(); } catch (_) { /* keep the old status */ }
        md.csBusy = false; if (md.tab === "ban") render();
      }
      async function checkCode(btn) {
        const v = (md.csVal || "").replace(/\D/g, "");
        if (v.length !== 6) { md.csErr = "Type the 6 digits from the DM."; return render(); }
        try { await call("/api/mod/code/check", { code: v }, btn); md.code = v; md.codeOk = true; md.csErr = ""; md.csVal = ""; render(); toast("Unlocked. You can ban now."); }
        catch (err) { md.csErr = err.message; md.csVal = ""; try { md.cs = await call("/api/mod/code/status", {}); md.csAt = Date.now(); } catch (_) { /* keep */ } render(); const i = $m("bcCode"); if (i) i.focus(); }
      }
      const waitLeft = () => md.cs && md.cs.resendIn ? Math.max(0, md.cs.resendIn - Math.floor((Date.now() - md.csAt) / 1000)) : 0;
      function gateHtml() {
        if (!md.cs) { loadCodeStatus(); return `<div class="gd-card"><div class="gd-empty"><i class="ti ti-refresh"></i>Checking...</div></div>`; }
        const c = md.cs, wait = waitLeft(), high = md.data.high;
        const note = (icon, t) => `<div class="bc-note" style="margin-top:12px"><i class="ti ti-${icon}"></i><span>${t}</span></div>`;
        let inner;
        if (c.error) inner = note("alert-circle", esc(c.error));
        else if (!c.botOn) inner = note("alert-circle", "The Discord bot is not connected, so SOVA cannot send the code." + (high ? " You can switch the code off in Settings until the bot is back." : " Ask a HighRank."));
        else if (!c.linked) inner = note("brand-discord", "Your Discord is not verified yet. Run <b>/verify</b> in the HopeStar server, then come back.");
        else inner = `<div class="gd-field"><span class="gd-label">6-digit code</span>
            <input type="text" id="bcCode" inputmode="numeric" pattern="[0-9]*" maxlength="6" autocomplete="one-time-code" placeholder="000000" value="${esc(md.csVal)}" style="font-size:22px;letter-spacing:.35em;text-align:center;max-width:260px" ${c.lockedFor ? "disabled" : ""}></div>
          ${md.csErr ? `<div class="bc-note bad" style="margin-top:4px"><i class="ti ti-alert-circle"></i><span>${esc(md.csErr)}</span></div>` : ""}
          ${c.lockedFor ? note("lock", "Too many wrong codes. Try again in " + Math.ceil((c.lockedFor - (Date.now() - md.csAt) / 1000) / 60) + " minute(s), or ask for a new code then.") : ""}
          <div class="bc-row" style="margin-top:12px;flex-wrap:wrap"><button type="button" class="primary-button" id="bcCodeGo" ${c.lockedFor ? "disabled" : ""}><i class="ti ti-lock-open"></i><span>Unlock</span></button>
            <button type="button" class="secondary-button" id="bcCodeSend" ${wait || c.lockedFor ? "disabled" : ""}><i class="ti ti-send"></i><span id="bcCodeSendT">${c.sent ? "Send a new code" : "Send my code"}${wait ? " (" + wait + "s)" : ""}</span></button></div>
          ${note("shield-check", c.sent ? "A code was sent to your Discord DMs today. It only works for you, and it ends tonight." : "SOVA is sending your code by DM.")}`;
        return `<div class="bc-grid" style="grid-template-columns:minmax(0,520px)"><div class="gd-card bc-form"><div class="gd-card-head"><div><div class="gd-card-title"><i class="ti ti-lock" style="margin-right:6px"></i>Enter your Ban Center code</div>
          <div class="gd-card-desc">The bot sends you a 6-digit code on Discord. It is yours only, never share it. It changes every day, and SOVA asks for it each time you open Ban Center.</div></div></div>${inner}</div></div>`;
      }
      setInterval(() => { const b = $m("bcCodeSendT"); if (!b || !md.cs) return; const w = waitLeft(), t = (md.cs.sent ? "Send a new code" : "Send my code") + (w ? " (" + w + "s)" : ""); if (b.textContent !== t) b.textContent = t; const btn = $m("bcCodeSend"); if (btn && !md.csBusy && !md.cs.lockedFor) btn.disabled = w > 0; }, 1000);
      function banHtml() {
        if (needCode()) return gateHtml();
        const f = md.f, d = md.data;
        return `${resultHtml()}<div class="bc-grid">
          <div class="gd-card bc-form">
            <div class="gd-field"><span class="gd-label">Player</span>
              <div class="bc-row"><input type="text" id="bcPlayer" maxlength="400" placeholder="${lim().maxTargets > 1 ? "Roblox username or ID. Up to " + lim().maxTargets + " players, separated by commas" : "Roblox username or user ID"}" value="${esc(f.player)}" autocomplete="off"><button type="button" class="secondary-button" id="bcFind"><i class="ti ti-search"></i><span>Check</span></button></div>
              <small id="bcLimits" style="display:block;margin-top:8px;opacity:.75">${esc(limitsText())}</small>
              <div id="bcWho" style="margin-top:10px">${whoHtml()}</div></div>
            <div class="gd-field"><span class="gd-label">Action</span>
              <div class="bc-seg" id="bcAct">${[["Warning", "Warning", d.warnDays + " day ban"], ["Tban", "Tban", lim().maxDays >= 3650 ? "Days you choose" : "Up to " + lim().maxDays + " days"], ["Ban", "Permanent", d.canPermBan ? "Until unbanned" : "Admin and above only"], ["Unban", "Unban", "Lift the ban"]].map(a => `<button type="button" data-a="${a[0]}" ${a[0] === "Ban" && !d.canPermBan ? "disabled title=\"Only Admin and above can ban permanently\"" : ""} class="${f.action === a[0] ? "on" : ""}"><b>${a[1]}</b><small>${a[2]}</small></button>`).join("")}</div></div>
            <div class="gd-field ${f.action === "Tban" ? "" : "hidden"}" id="bcDaysBox"><span class="gd-label">How long</span>
              <div class="bc-row"><div class="bc-chips" id="bcDays">${DAYS.map(n => `<button type="button" data-d="${n}" ${n > lim().maxDays ? `disabled title="${esc(lim().tier)} can ban for up to ${lim().maxDays} days"` : ""} class="${Number(f.days) === n ? "on" : ""}">${n} day${n === 1 ? "" : "s"}</button>`).join("")}</div>
                <input type="number" id="bcDaysNum" min="1" max="${lim().maxDays}" value="${esc(f.days)}" style="max-width:110px" aria-label="Days"></div></div>
            <div class="gd-field"><span class="gd-label" id="bcReasonLabel">${f.action === "Unban" ? "Why unban (optional)" : "Reason (the player sees this)"}</span>
              <div class="bc-chips ${f.action === "Unban" ? "hidden" : ""}" id="bcReasons" style="margin-bottom:8px">${REASONS.map(r => `<button type="button" data-r="${esc(r)}">${esc(r)}</button>`).join("")}</div>
              <textarea id="bcReason" rows="2" maxlength="400" placeholder="e.g. Exploiting: fly hack in round 3">${esc(f.reason)}</textarea></div>
            <div class="bc-two"><div class="gd-field"><span class="gd-label">Proof link (optional)</span><input type="text" id="bcProof" maxlength="500" placeholder="Video, screenshot or ticket" value="${esc(f.proof)}"></div>
              <div class="gd-field"><span class="gd-label">Private note (optional)</span><input type="text" id="bcNote" maxlength="600" placeholder="Only you and HighRank see this" value="${esc(f.note)}"></div></div>
            ${d.games.length > 1 ? `<div class="gd-field"><span class="gd-label">Games</span><div class="bc-chips" id="bcGames">${d.games.map(g => `<button type="button" data-g="${esc(g.id)}" class="${!f.games || f.games.includes(g.id) ? "on" : ""}">${esc(g.name)}</button>`).join("")}</div></div>` : ""}
            <label class="bc-check ${f.action === "Unban" ? "hidden" : ""}" id="bcAltBox"><input type="checkbox" id="bcAlts" ${f.alts ? "checked" : ""}><span>Also ban their alt accounts<small>Roblox blocks other accounts it links to this player.</small></span></label>
            <button type="button" class="primary-button" id="bcGo" style="margin-top:16px;width:100%;justify-content:center;min-height:46px"><i class="ti ti-gavel"></i><span id="bcGoText">${esc(actLabel(f))}</span></button>
          </div>
          <div class="gd-stack"><div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Before you confirm</div></div></div><div id="bcSum">${sumHtml()}</div></div></div>
        </div>`;
      }
      function banSync() {
        const f = md.f;
        document.querySelectorAll("#bcAct button").forEach(b => b.classList.toggle("on", b.dataset.a === f.action));
        document.querySelectorAll("#bcDays button").forEach(b => b.classList.toggle("on", Number(b.dataset.d) === Number(f.days)));
        document.querySelectorAll("#bcGames button").forEach(b => b.classList.toggle("on", !f.games || f.games.includes(b.dataset.g)));
        $m("bcDaysBox").classList.toggle("hidden", f.action !== "Tban");
        $m("bcReasons").classList.toggle("hidden", f.action === "Unban");
        $m("bcAltBox").classList.toggle("hidden", f.action === "Unban");
        $m("bcReasonLabel").textContent = f.action === "Unban" ? "Why unban (optional)" : "Reason (the player sees this)";
        $m("bcGoText").textContent = actLabel(f);
        $m("bcSum").innerHTML = sumHtml();
      }
      async function findPlayer(btn) {
        const v = md.f.player.trim();
        if (!v) { toast("Type a Roblox username or user ID.", "error"); return; }
        if (targetsOf(v).length > 1) { toast("Check one player at a time. Take out the commas to check.", "error"); return; }
        try { md.found = await call("/api/mod/check", { player: v }, btn); md.draft = null; md.recent = [{ id: md.found.player.id, name: md.found.player.name }].concat((md.recent || []).filter(x => String(x.id) !== String(md.found.player.id))).slice(0, 8); if ($m("bcWho")) $m("bcWho").innerHTML = whoHtml(); if ($m("bcSum")) $m("bcSum").innerHTML = sumHtml(); if (md.tab === "check") render(); }
        catch (err) { md.found = null; if ($m("bcWho")) $m("bcWho").innerHTML = ""; toast(err.message, "error"); }
      }
      async function submitBan(btn) {
        const f = md.f;
        if (!f.player.trim()) { toast("Type the player first.", "error"); $m("bcPlayer").focus(); return; }
        if (f.action !== "Unban" && f.reason.trim().length < 3) { toast("Write the reason.", "error"); $m("bcReason").focus(); return; }
        const who = targetsOf(f.player), l = lim();
        if (who.length > l.maxTargets) { toast(`${l.tier} can ${f.action === "Unban" ? "unban" : "ban"} up to ${l.maxTargets} player${l.maxTargets === 1 ? "" : "s"} at a time. You typed ${who.length}.`, "error"); return; }
        if (f.action === "Tban" && !(Number(f.days) >= 1 && Number(f.days) <= 3650)) { toast("Days must be from 1 to 3650.", "error"); return; }
        if (f.action === "Tban" && Number(f.days) > l.maxDays) { toast(`${l.tier} can ban for up to ${l.maxDays} days. Ask an Admin for a longer ban.`, "error"); return; }
        const wait = f.action === "Unban" ? 0 : Math.ceil(((md.coolUntil || 0) - Date.now()) / 1000);
        if (wait > 0) { toast(`Wait ${wait} more second${wait === 1 ? "" : "s"} before the next ban.`, "error"); return; }
        if (!await sovaConfirm(`${actLabel(f)} for ${who.length > 1 ? who.length + " players (" + who.join(", ") + ")" : (md.found ? md.found.player.name : who[0] || f.player.trim())}?`)) return;
        try {
          const d = await call("/api/mod/ban", { player: f.player.trim(), action: f.action, days: Number(f.days), reason: f.reason, note: f.note, proof: f.proof, alts: f.alts, games: f.games || [], code: md.code }, btn);
          md.data = d; md.last = d.done.entry; md.lastAll = d.done.entries && d.done.entries.length ? d.done.entries : [d.done.entry]; md.found = null;
          if (f.action !== "Unban" && lim().cooldownSec) md.coolUntil = Date.now() + lim().cooldownSec * 1000;
          md.f = Object.assign(md.f, { player: "", reason: "", note: "", proof: "", alts: false });
          render();
          { const r = $m("bcResult"); if (r && r.scrollIntoView) r.scrollIntoView({ behavior: "smooth", block: "start" }); }
          const many = d.done.count > 1 ? d.done.count + " players. " : "";
          toast(d.done.sent ? "Done. " + many + "Sent to Roblox and logged." : "Logged. " + many + md.last.roblox, d.done.sent ? "ok" : "error");
        } catch (err) {
          toast(err.message, "error");
          // The code was refused (for example the day changed): ask for it again before anything else.
          if (/No code for today|Wrong code|Locked for|Too many wrong codes/.test(err.message)) { md.codeOk = false; md.code = ""; md.cs = null; md.csAuto = true; md.csErr = ""; render(); }
        }
      }

      /* ── Check player ── */
      const itemHtml = b => `<div class="bc-item"><div class="bc-item-top"><span class="bc-pill ${esc(b.action)}">${esc(b.label)}</span><b>${esc(b.username)}</b><small>ID ${esc(b.robloxId)}</small><span class="grow"></span><small>${esc(when(b.at))}</small></div>
        <p>${esc(b.reason || "No reason written")}</p>
        <small>${esc(b.game || "No game")} · by ${esc(b.by)} · ${esc(b.id)}${b.posted ? " · posted in Discord" : ""}</small><small>${esc(b.roblox)}</small>
        ${b.note ? `<small>Note: ${esc(b.note)}</small>` : ""}${b.proof ? `<small>Proof: ${esc(b.proof)}</small>` : ""}
        <div><button type="button" class="secondary-button" data-copy="${esc(b.id)}"><i class="ti ti-copy"></i><span>Copy log</span></button></div></div>`;
      const STAR_INFO = [["safe", "Safe Star", "Clean record. Follows the game rules.", "shield-check"], ["trust", "Trust Star", "The account is real and not an alt.", "user-check"], ["community", "Community Star", "Behaves well with other players.", "users"]];
      /* ── Check player: search, saved watch list, player card + Safety Star check, then four tabs ── */
      const starRow = n => `<span class="bc-bigstars" aria-label="${n} of 3 stars">${[1, 2, 3].map(k => `<i class="${k <= n ? "on" : ""}">★</i>`).join("")}</span>`;
      const pchips = list => list.map(x => `<button type="button" class="bc-pchip ${md.found && md.found.player.id === String(x.id) ? "on" : ""}" data-chk="${esc(x.id)}"><img alt="" src="/public/avatar?id=${esc(x.id)}&img=1" onerror="this.style.visibility='hidden'"><span><b>${esc(x.name)}</b><small>${esc(x.id)}</small></span></button>`).join("");
      function starsHtml(p) {
        const s = p.standard;
        return STAR_INFO.map(x => `<div class="bc-sc ${s.stars[x[0]] ? "on" : ""}"><h4><i class="ti ti-${x[3]}"></i>${x[1]}${s.stars[x[0]] ? " <span class=\"bc-pill ok\">Earned</span>" : " <span class=\"bc-pill\">Not earned</span>"}</h4><p>${x[2]}</p>
          ${s.groups[x[0]].map(c => `<div class="bc-ck ${c.ok ? "ok" : "no"}"><i class="ti ti-${c.ok ? "circle-check" : "circle-x"}"></i><span>${esc(c.label)}<small>${esc(c.value)}</small></span></div>`).join("")}</div>`).join("");
      }
      function timelineHtml(p) {
        const pr = p.profile, ev = [];
        p.history.forEach(h => ev.push({ at: h.at, ic: h.action === "Unban" ? "lock-open" : h.action === "Warning" ? "alert-triangle" : "gavel", cl: h.action === "Unban" ? "ok" : h.action === "Warning" ? "warn" : "bad", t: (h.action === "Ban" ? "Permanent ban" : h.action === "Tban" ? "Temporary ban" : h.action) + (h.reason ? ": " + h.reason : ""), by: h.by, kind: "Ban log" }));
        pr.notes.forEach(n => ev.push({ at: n.at, ic: "note", cl: "", t: n.text, by: n.by, kind: "Note" }));
        pr.alts.forEach(a => ev.push({ at: a.at, ic: "users", cl: a.status === "confirmed" ? "bad" : "warn", t: "Alt account linked: " + a.name + " (" + a.status + ")", by: a.by, kind: "Alt" }));
        ev.sort((a, b) => String(b.at).localeCompare(String(a.at)));
        return ev.length ? `<div class="bc-tl">${ev.map(e => `<div class="bc-tli"><span class="bc-tlic ${e.cl}"><i class="ti ti-${e.ic}"></i></span><div class="t"><b>${esc(e.t)}</b><small>${esc(e.kind)} · ${esc(when(e.at))}${e.by ? " · by " + esc(e.by) : ""}</small></div></div>`).join("")}</div>` : `<div class="gd-empty"><i class="ti ti-circle-check"></i>Nothing in this player's history yet.</div>`;
      }
      function ptabHtml(p) {
        const pr = p.profile, dr = md.draft || (md.draft = {}), rate = dr.rate != null ? dr.rate : pr.mine, tags = dr.tags || pr.tags, t = md.ptab || "history";
        if (t === "history") return `<div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Full history</div><div class="gd-card-desc">Bans, warnings, notes and alt links, newest first.</div></div></div>${timelineHtml(p)}</div>`;
        if (t === "logs") return `<div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Ban logs for this player</div></div></div><div class="bc-list">${p.history.length ? p.history.map(itemHtml).join("") : `<div class="gd-empty"><i class="ti ti-circle-check"></i>No bans or warnings logged in SOVA for this player.</div>`}</div></div>`;
        if (t === "alts") {
          const alts = pr.alts.map(a => `<div class="bc-li2"><div class="t"><b>${esc(a.name)}</b> <span class="bc-pill ${a.status === "confirmed" ? "bad" : a.status === "cleared" ? "ok" : "Warning"}">${esc(a.status)}</span><small>${esc(a.by)} · ${esc(when(a.at))}${a.note ? " · " + esc(a.note) : ""}</small></div>
            ${md.data.high ? `<button type="button" class="secondary-button" data-altst="${esc(a.id)}" data-v="confirmed">Confirm</button><button type="button" class="secondary-button" data-altst="${esc(a.id)}" data-v="cleared">Clear</button><button type="button" class="remove-button" data-altrm="${esc(a.id)}" aria-label="Remove link"><i class="ti ti-x"></i></button>` : ""}</div>`).join("");
          return `<div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Possible alt accounts</div><div class="gd-card-desc">Link an account you think is the same person. A HighRank confirms or clears it. Ban evasion is a rule break. When you ban, the Ban API can also block alt accounts for you.</div></div></div>
            ${alts || `<div class="gd-empty" style="padding:10px"><i class="ti ti-circle-check"></i>No alt accounts linked.</div>`}
            <div class="bc-row" style="margin-top:10px"><input type="text" id="bcAltName" maxlength="40" placeholder="Alt username or ID" value="${esc(dr.alt || "")}" autocomplete="off"><button type="button" class="secondary-button" id="bcAltAdd"><i class="ti ti-link"></i><span>Link</span></button></div></div>`;
        }
        const notes = pr.notes.map(n => `<div class="bc-li2"><div class="t">${esc(n.text)}<small>${esc(n.by)} · ${esc(when(n.at))}</small></div>${n.mine ? `<button type="button" class="remove-button" data-nrm="${esc(n.id)}" aria-label="Remove note"><i class="ti ti-x"></i></button>` : ""}</div>`).join("");
        return `<div class="bc-two"><div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Staff rating</div><div class="gd-card-desc">${pr.rating.n ? "Average " + pr.rating.avg + " from " + pr.rating.n + " staff." : "Nobody rated this player yet."} Your rating is saved with your name. Press your star again to take it back.</div></div></div>
            <div class="bc-stars" id="bcRate">${[1, 2, 3, 4, 5].map(n => `<button type="button" class="${n <= rate ? "on" : ""}" data-rate="${n}" aria-label="${n} star${n === 1 ? "" : "s"}">${n <= rate ? "★" : "☆"}</button>`).join("")}</div>
            <div class="bp-sub" style="margin:10px 0 6px;font-size:12px;color:var(--muted)">Tags</div>
            <div class="bc-chips">${pr.tagList.good.concat(pr.tagList.bad).map(t2 => `<button type="button" class="${tags.includes(t2) ? "on" : ""}" data-tag="${esc(t2)}">${esc(t2)}</button>`).join("")}</div>
            <div class="bc-row" style="margin-top:12px"><span style="flex:1"></span><button type="button" class="primary-button" id="bcRateSave"><i class="ti ti-circle-check"></i><span>Save rating</span></button></div></div>
          <div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Notes</div><div class="gd-card-desc">Only staff see these. No passwords, no real names, no phone numbers.</div></div></div>
            ${notes || `<div class="gd-empty" style="padding:10px"><i class="ti ti-message-circle"></i>No notes yet.</div>`}
            <div class="bc-row" style="margin-top:10px"><input type="text" id="bcNewNote" maxlength="400" placeholder="Write a note about this player" value="${esc(dr.note || "")}" autocomplete="off"><button type="button" class="secondary-button" id="bcNoteAdd"><i class="ti ti-plus"></i><span>Add</span></button></div></div></div>`;
      }
      function checkHtml() {
        const p = md.found, d = md.data, watched = d.watched || [], recent = (md.recent || []).filter(r => !watched.some(w => String(w.id) === String(r.id)));
        const bar = `<div class="gd-card bc-form"><div class="gd-field"><span class="gd-label">Player</span>
            <div class="bc-row"><input type="text" id="bcPlayer" maxlength="40" placeholder="Roblox username or user ID" value="${esc(md.f.player)}" autocomplete="off"><button type="button" class="primary-button" id="bcFind"><i class="ti ti-shield-search"></i><span>Check player</span></button></div></div>
          <div class="bc-sub"><i class="ti ti-star"></i> Special interest <small>(saved)</small></div>
          <div class="bc-pchips">${pchips(watched) || `<span class="muted" style="font-size:13px">Nobody yet. Press "Special interest" on a player to keep them here.</span>`}</div>
          ${recent.length ? `<div class="bc-sub" style="margin-top:12px">Checked this session <small>(not saved)</small></div><div class="bc-pchips">${pchips(recent)}</div>` : ""}</div>`;
        if (!p) return `<div class="gd-stack">${bar}<p class="muted" style="margin:2px 4px;font-size:13px">Type a username, or the number in the player's Roblox profile link.</p></div>`;
        const s = p.standard, pr = p.profile, live = p.live.filter(x => x.known && x.active), n = p.standard.count;
        const tile = (l, v) => `<div class="bc-tile"><div class="l">${l}</div><div class="n">${v}</div></div>`;
        const tabs = [["history", "History"], ["rate", "Notes & rating"], ["alts", "Alt accounts (" + pr.alts.length + ")"], ["logs", "Ban logs (" + p.history.length + ")"]];
        return `<div class="gd-stack">${bar}
          <div class="bc-top"><div class="gd-card"><div class="bc-who"><img alt="" src="/public/avatar?id=${esc(p.player.id)}&img=1" onerror="this.style.visibility='hidden'">
              <div style="min-width:0;flex:1"><b style="font-size:17px">${esc(p.player.displayName || p.player.name)}</b><small>@${esc(p.player.name)} · ID ${esc(p.player.id)}${p.player.created ? " · joined " + esc(new Date(p.player.created).getFullYear()) : ""}</small>
                ${pr.tags.length ? `<div class="bc-chips" style="margin-top:6px">${pr.tags.map(t => `<span class="bc-pill">${esc(t)}</span>`).join("")}</div>` : ""}</div></div>
            <div class="bc-big">${starRow(n)}<div><b>${n} / 3 Safety Star</b><span class="bc-pill ${s.verdict === "Safe player" ? "ok" : s.verdict === "High risk" ? "bad" : s.verdict === "Watch" ? "Warning" : ""}">${esc(s.verdict || p.standard.level)}</span></div></div>
            <div class="bc-live ${live.length ? "bad" : "ok"}"><i class="ti ti-${live.length ? "shield-x" : "shield-check"}"></i><div><b>${live.length ? "Banned now in " + esc(live.map(x => x.game).join(", ")) : p.live.some(x => x.known) ? "Not banned" : "Ban status unknown"}</b><small>Live from the Roblox Ban API</small></div></div>
            ${p.live.length > 1 || !p.live.some(x => x.known) ? `<div class="bc-list" style="margin-top:8px">${p.live.map(x => `<div class="bc-sum"><div><span>${esc(x.game)}</span><b>${x.known ? (x.active ? "Banned" + (x.until ? " until " + esc(when(x.until)) : " (permanent)") : "Not banned") : esc(x.error || "Unknown")}</b></div></div>`).join("")}</div>` : ""}
            <div class="bc-tiles" style="margin-top:10px;grid-template-columns:repeat(4,minmax(0,1fr))">${tile("Trust", s.score)}${tile("Bans", p.counts.ban + p.counts.tban)}${tile("Warnings", p.counts.warning)}${tile("Alts", pr.alts.length)}</div>
            <div class="bc-row" style="margin-top:12px;flex-wrap:wrap"><button type="button" class="secondary-button bc-watch ${pr.watch ? "on" : ""}" data-watch="${pr.watch ? "0" : "1"}"><i class="ti ti-star${pr.watch ? "-filled" : ""}"></i><span>Special interest</span></button>
              <a class="secondary-button" href="https://www.roblox.com/users/${esc(p.player.id)}/profile" target="_blank" rel="noopener"><i class="ti ti-external-link"></i><span>Roblox profile</span></a>
              <button type="button" class="primary-button" data-banthis="1" style="margin-left:auto"><i class="ti ti-gavel"></i><span>Ban this player</span></button></div>
            ${pr.alts.some(a => a.status !== "cleared") ? `<div class="bc-note" style="margin-top:12px"><i class="ti ti-users"></i><span>Possible alt accounts: ${pr.alts.filter(a => a.status !== "cleared").map(a => `<b>${esc(a.name)}</b>`).join(", ")}.</span></div>` : ""}</div>
            <div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Safety Star check</div><div class="gd-card-desc">A star is earned only when every check passes. Trust score ${s.score} (${esc(s.level)}). Bans that were lifted early do not count. The numbers are in Settings, Roblox Ban API.</div></div></div><div class="bc-std one">${starsHtml(p)}</div></div></div>
          <div class="bc-chips bc-ptabs">${tabs.map(t => `<button type="button" data-ptab="${t[0]}" class="${(md.ptab || "history") === t[0] ? "on" : ""}">${t[1]}</button>`).join("")}</div>
          ${ptabHtml(p)}</div>`;
      }

      /* ── Ban log ── */
      function logHtml() {
        const d = md.data, q = md.q.trim().toLowerCase();
        const mine = d.bans.filter(b => b.mine);
        const n = (list, a) => list.filter(b => b.action === a).length;
        const rows = d.bans.filter(b => (!md.fa || b.action === md.fa) && (!md.mine || b.mine) && (!q || (b.username + " " + b.robloxId + " " + b.by + " " + b.reason + " " + b.id).toLowerCase().includes(q)));
        let staff = "";
        if (d.high) {
          const by = {};
          d.bans.forEach(b => { const s = by[b.by] || (by[b.by] = { Ban: 0, Tban: 0, Warning: 0, Unban: 0 }); s[b.action] += 1; });
          const names = Object.keys(by).sort((a, b) => (by[b].Ban + by[b].Tban + by[b].Warning) - (by[a].Ban + by[a].Tban + by[a].Warning));
          if (names.length) staff = `<div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">By staff member</div><div class="gd-card-desc">Only HighRank sees this.</div></div></div>
            <div class="bc-list">${names.map(k => `<div class="bc-sum"><div><span>${esc(k)}</span><b>${by[k].Ban} ban · ${by[k].Tban} tban · ${by[k].Warning} warning · ${by[k].Unban} unban</b></div></div>`).join("")}</div></div>`;
        }
        return `<div class="gd-stack">
          <div class="bc-tiles"><div class="bc-tile"><div class="l">Your bans</div><div class="n">${n(mine, "Ban")}</div></div><div class="bc-tile"><div class="l">Your tbans</div><div class="n">${n(mine, "Tban")}</div></div><div class="bc-tile"><div class="l">Your warnings</div><div class="n">${n(mine, "Warning")}</div></div><div class="bc-tile"><div class="l">Your unbans</div><div class="n">${n(mine, "Unban")}</div></div></div>
          <div class="bc-filter"><input type="text" id="bcQ" placeholder="Search player, ID, staff or reason" value="${esc(md.q)}">
            <select id="bcFa" aria-label="Action"><option value="">All actions</option>${["Ban", "Tban", "Warning", "Unban"].map(a => `<option value="${a}" ${md.fa === a ? "selected" : ""}>${a}</option>`).join("")}</select>
            <button type="button" class="secondary-button" id="bcMine"><i class="ti ti-${md.mine ? "circle-check" : "circle"}"></i><span>Only mine</span></button></div>
          <div class="bc-list" id="bcRows">${rows.length ? rows.slice(0, 100).map(itemHtml).join("") : `<div class="gd-empty"><i class="ti ti-list-details"></i>${d.bans.length ? "Nothing matches." : "No actions logged yet."}</div>`}</div>
          ${staff}</div>`;
      }

      /* ── Leave ── */
      const leaveItem = l => `<div class="bc-item"><div class="bc-item-top"><span class="bc-pill ${l.status === "Active" ? (l.due ? "Warning" : "Tban") : "ok"}">${l.status === "Active" ? (l.due ? "Return date passed" : "On leave") : esc(l.status)}</span><b>${esc(l.name)}</b><small>${esc(l.role)}</small><span class="grow"></span><small>${esc(l.id)}</small></div>
        <p>${esc(l.duration)} · back on ${esc(l.returnNice)}</p><small>Reason: ${esc(l.reason)}</small>
        ${l.status === "Active" && (l.mine || md.data.high) ? `<div class="bc-row" style="flex-wrap:wrap"><button type="button" class="secondary-button" data-back="${esc(l.id)}"><i class="ti ti-circle-check"></i><span>${l.mine ? "I am back" : "Mark as back"}</span></button><button type="button" class="secondary-button" data-more="${esc(l.id)}"><i class="ti ti-clock"></i><span>Extend</span></button></div>` : ""}</div>`;
      function leaveHtml() {
        const d = md.data, f = md.lv, mine = d.leaves.find(l => l.mine && l.status === "Active");
        const active = d.leaves.filter(l => l.status === "Active"), old = d.leaves.filter(l => l.status !== "Active").slice(0, 30);
        return `<div class="bc-grid">
          <div class="gd-stack">
            <div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">On leave now</div><div class="gd-card-desc">On the return date the bot asks the person by DM: back, or more leave.</div></div></div>
              <div class="bc-list">${active.length ? active.map(leaveItem).join("") : `<div class="gd-empty"><i class="ti ti-beach"></i>Nobody is on leave.</div>`}</div></div>
            ${old.length ? `<div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Earlier</div></div></div><div class="bc-list">${old.map(leaveItem).join("")}</div></div>` : ""}
          </div>
          <div class="gd-card bc-form"><div class="gd-card-head"><div><div class="gd-card-title">Request leave</div><div class="gd-card-desc">Same as <b>/leave</b> in Discord.</div></div></div>
            ${mine ? `<div class="bc-note"><i class="ti ti-alert-circle"></i><span>You are on leave until ${esc(mine.returnNice)}. Extend it or end it first.</span></div>` : `
            <div class="gd-field"><span class="gd-label">Role</span><input type="text" data-lv="role" maxlength="60" placeholder="e.g. Mod" value="${esc(f.role)}"></div>
            <div class="gd-field"><span class="gd-label">Duration</span><input type="text" data-lv="duration" maxlength="80" placeholder="e.g. one week" value="${esc(f.duration)}"></div>
            <div class="gd-field"><span class="gd-label">Return date</span><input type="date" data-lv="returnDate" min="${esc(d.today)}" value="${esc(f.returnDate)}"></div>
            <div class="gd-field"><span class="gd-label">Reason</span><input type="text" data-lv="reason" maxlength="400" placeholder="e.g. exams" value="${esc(f.reason)}"></div>
            <button type="button" class="primary-button" id="bcLeaveGo" style="width:100%;justify-content:center;min-height:44px"><i class="ti ti-send"></i><span>Send leave request</span></button>`}
            <div class="bc-note ${d.logOn.loa && d.botConnected ? "ok" : ""}" style="margin-top:12px"><i class="ti ti-brand-discord"></i><span>${d.logOn.loa && d.botConnected ? "The bot posts it in the leave channel." : "No leave channel yet. A HighRank picks it in Settings."}</span></div>
          </div></div>`;
      }
      function openExtend(id) {
        const l = md.data.leaves.find(x => x.id === id); if (!l) return;
        const m = gOpenModal(`<h3>Extend leave</h3><p class="muted" style="margin:6px 0 14px">${esc(l.name)} is away until ${esc(l.returnNice)}. The bot posts the new dates in the leave channel.</p>
          <div class="bc-form"><div class="gd-field"><span class="gd-label">New duration</span><input type="text" id="exDur" maxlength="80" placeholder="e.g. one more week"></div>
          <div class="gd-field"><span class="gd-label">New return date</span><input type="date" id="exDay" min="${esc(md.data.today)}"></div>
          <div class="gd-field"><span class="gd-label">Reason</span><input type="text" id="exWhy" maxlength="400" value="${esc(l.reason)}"></div></div>
          <div style="margin-top:14px;display:flex;gap:8px;justify-content:flex-end"><button type="button" class="secondary-button" id="exNo">Cancel</button><button type="button" class="primary-button" id="exGo"><i class="ti ti-send"></i><span>Extend</span></button></div>`);
        m.querySelector("#exNo").onclick = () => gCloseModal();
        m.querySelector("#exGo").onclick = async e => {
          try { md.data = await call("/api/mod/loa/answer", { id, duration: m.querySelector("#exDur").value, returnDate: m.querySelector("#exDay").value, reason: m.querySelector("#exWhy").value }, e.currentTarget); gCloseModal(); render(); toast("Leave extended."); }
          catch (err) { toast(err.message, "error"); }
        };
      }

      /* ── Settings (HighRank) ── */
      function setHtml() {
        const d = md.data, c = d.cfg;
        const sel = (k, label, hint) => `<div class="gd-field"><span class="gd-label">${label}</span><select data-ch="${k}"><option value="">Do not post</option>${d.channels.map(x => `<option value="${esc(x.id)}" ${c[k] === x.id ? "selected" : ""}>${esc(x.label)}</option>`).join("")}</select>${hint ? `<small class="muted">${hint}</small>` : ""}</div>`;
        const games = (md.games || (md.games = c.games.map(g => ({ id: g.id, name: g.name }))));
        return `<div class="bc-grid">
          <div class="gd-stack">
            <div class="gd-card bc-form"><div class="gd-card-head"><div><div class="gd-card-title">Ban Center code</div><div class="gd-card-desc">Each staff member gets their own 6-digit code by DM, new every day. It is asked each time Ban Center opens.</div></div><span class="bc-pill ${d.codeOn ? "ok" : "bad"}">${d.codeOn ? "On" : "Off"}</span></div>
              <div class="bc-row" style="flex-wrap:wrap">${d.codeOn ? `<button type="button" class="secondary-button" data-codeset="off"><i class="ti ti-lock-open"></i><span>Switch off</span></button>` : `<button type="button" class="primary-button" data-codeset="on"><i class="ti ti-lock"></i><span>Switch on</span></button>`}</div>
              <div class="bc-note" style="margin-top:12px"><i class="ti ti-info-circle"></i><span>Switch it off only if the Discord bot is down. Anyone without a verified Discord cannot get a code.</span></div></div>
            <div class="gd-card bc-form"><div class="gd-card-head"><div><div class="gd-card-title">Log channels</div><div class="gd-card-desc">The bot posts here itself. No webhooks.</div></div></div>
              ${d.botConnected ? "" : `<div class="bc-note" style="margin-bottom:12px"><i class="ti ti-alert-circle"></i><span>The Discord bot is not connected, so nothing is posted yet.</span></div>`}
              ${d.channels.length ? "" : `<div class="bc-note" style="margin-bottom:12px"><i class="ti ti-alert-circle"></i><span>The bot has not reported its channels yet. Start the bot, then open this page again.</span></div>`}
              ${sel("banCh", "Permanent bans")}${sel("tbanCh", "Tbans and warnings", "Empty: they go to the permanent ban channel.")}${sel("unbanCh", "Unbans")}${sel("loaCh", "Leave requests (LOA)")}<label class="gd-field" style="flex-direction:row;align-items:center;gap:10px;margin-top:6px;cursor:pointer"><input type="checkbox" data-loa-approve ${c.loaApprove ? "checked" : ""}><span>HighRank must approve each leave request</span></label></div>
            <div class="gd-card bc-form"><div class="gd-card-head"><div><div class="gd-card-title">Games</div><div class="gd-card-desc">Bans are sent to every game listed here.</div></div></div>
              <div id="bcGameRows">${games.map((g, i) => `<div class="bc-game"><input type="text" data-gn="${i}" maxlength="60" placeholder="Game name" value="${esc(g.name)}"><input type="text" data-gi="${i}" inputmode="numeric" maxlength="14" placeholder="Universe ID" value="${esc(g.id)}"><button type="button" class="secondary-button" data-gt="${i}">Test</button><button type="button" class="remove-button" data-gx="${i}" aria-label="Remove game"><i class="ti ti-trash"></i></button></div>`).join("")}</div>
              <button type="button" class="secondary-button" id="bcGameAdd"><i class="ti ti-plus"></i><span>Add game</span></button></div>
            <button type="button" class="primary-button" id="bcSave" style="justify-content:center;min-height:44px"><i class="ti ti-circle-check"></i><span>Save settings</span></button>
          </div>
          <div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Roblox Ban API</div><div class="gd-card-desc">${d.robloxReady ? "The key is set." : "The key is not set yet."}</div></div><span class="bc-pill ${d.robloxReady ? "ok" : "bad"}">${d.robloxReady ? "Connected" : "Not connected"}</span></div>
            <ol class="bc-steps"><li>Roblox Creator Hub, <b>Open Cloud</b>, <b>API Keys</b>, <b>Create API Key</b>.</li><li>Add <code>user-restrictions</code>, pick each game, allow <b>Read</b> and <b>Write</b>.</li>
              <li>Cloudflare, Workers, <b>sova</b>, Settings, Variables and Secrets: add a <b>Secret</b> named <code>ROBLOX_BAN_KEY</code> and paste the key there.</li>
              <li>The Universe ID is in Creator Hub: the game's menu, <b>Copy Universe ID</b>. Add it on the left, save, then press <b>Test</b>.</li></ol>
            <div class="bc-note" style="margin-top:12px"><i class="ti ti-lock"></i><span>Never paste the key in chat, Discord or GitHub. SOVA never shows it.</span></div></div>
        </div>`;
      }

      /* ── Staff profiles ── */
      const dayN = iso => { if (!iso) return ""; const t = new Date(iso); return isNaN(t) ? "" : t.toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric" }); };
      const rel = iso => { if (!iso) return "never"; const m = Math.round((Date.now() - new Date(iso).getTime()) / 60000); return m < 5 ? "Now" : m < 60 ? m + " min ago" : m < 1440 ? Math.round(m / 60) + " h ago" : Math.round(m / 1440) + " d ago"; };
      async function loadStaff() {
        if (md.st.loading) return; md.st.loading = true;
        try { md.st.data = await call("/api/mod/staff"); if (!md.st.sel || !md.st.data.staff.some(x => x.robloxId === md.st.sel)) md.st.sel = (md.st.data.staff[0] || {}).robloxId || ""; }
        catch (err) { md.st.data = { staff: [], error: err.message }; }
        md.st.loading = false; if (md.tab === "staff") render();
      }
      function staffHtml() {
        const S = md.st, d = S.data;
        if (!d) { loadStaff(); return `<div class="gd-card"><div class="gd-empty"><i class="ti ti-refresh"></i>Loading...</div></div>`; }
        if (d.error) return `<div class="gd-card"><div class="gd-empty"><i class="ti ti-alert-circle"></i>${esc(d.error)}</div></div>`;
        const p = d.staff.find(x => x.robloxId === S.sel) || d.staff[0];
        if (!p) return `<div class="gd-card"><div class="gd-empty"><i class="ti ti-users"></i>No staff yet.</div></div>`;
        const tile = (l, v) => `<div class="bc-tile"><div class="l">${l}</div><div class="n">${v}</div></div>`;
        // Row 1: everyone in a strip you swipe sideways. Row 2: the profile. Nobody has to scroll a long list to reach it.
        const list = d.high ? `<div class="st-strip" id="stStrip" role="tablist" aria-label="Staff">${d.staff.map(x => `<button type="button" role="tab" class="st-chip${x.robloxId === p.robloxId ? " on" : ""}" data-st="${esc(x.robloxId)}" aria-selected="${x.robloxId === p.robloxId}"><b>${esc(x.name)}${x.me ? " (you)" : ""}</b><small>${esc(x.group || x.position || x.access)}</small>${x.star ? `<i class="ti ti-star st-star" title="Staff Star"></i>` : ""}</button>`).join("")}</div>` : "";
        const sub = S.sub === "all" ? "all" : "who";
        const rows = p.log.filter(x => sub === "all" || x.action === "Ban" || x.action === "Tban");
        const slog = p.me && d.allow ? `<div class="gd-card bc-form"><div class="gd-card-head"><div><div class="gd-card-title">Your slogan on the website</div><div class="gd-card-desc">Up to ${d.max} characters. Shown on the HopeStar website under Our Staff.</div></div></div>
            <div class="gd-field"><span class="gd-label">Pick one of the ${d.defaults.length} defaults</span><select id="stPick"><option value="">Choose...</option>${d.defaults.map(q => `<option>${esc(q)}</option>`).join("")}</select></div>
            <div class="gd-field"><span class="gd-label">Or write your own</span><input type="text" id="stSlogan" maxlength="${d.max}" value="${esc(S.slogan != null && S.slogan !== "" ? S.slogan : p.slogan)}"></div>
            <div class="bc-row" style="flex-wrap:wrap"><button type="button" class="primary-button" data-sl="save"><i class="ti ti-circle-check"></i><span>Save</span></button><button type="button" class="secondary-button" data-sl="random"><i class="ti ti-refresh"></i><span>Random</span></button>${p.ownSlogan ? `<button type="button" class="secondary-button" data-sl="reset"><span>Use my default</span></button>` : ""}</div></div>` : "";
        return `<div class="st-wrap">${list}<div class="gd-stack">
          <div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">${esc(p.name)}${p.me ? " · My profile" : ""}</div><div class="gd-card-desc">${esc([p.group || p.position || p.access, p.since ? "since " + dayN(p.since) : "", "active " + rel(p.lastLogin)].filter(Boolean).join(" · "))}</div></div>${p.star ? `<span class="bc-pill ok"><i class="ti ti-star"></i>Staff Star earned</span>` : `<span class="bc-pill">Staff Star not yet</span>`}</div>
            <div class="bc-tiles" style="grid-template-columns:repeat(auto-fit,minmax(120px,1fr))">${tile("Bans", p.bans)}${tile("All actions", p.actions)}${tile("With proof", p.proof + "%")}${tile("Overturned", p.overturned)}${tile("Appeals reviewed", p.appeals)}${tile("Strikes", p.strikes)}</div></div>
          <div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">Staff Star check (no abuse of power)</div><div class="gd-card-desc">A star is earned only when every check passes.</div></div></div>
            <div class="bc-list">${p.checks.map(c => `<div class="bc-item"><div class="bc-item-top"><span class="bc-pill ${c.ok ? "ok" : "bad"}"><i class="ti ti-${c.ok ? "check" : "x"}"></i>${c.ok ? "Pass" : "Fail"}</span><b>${esc(c.label)}</b></div><small>${esc(c.value)}</small></div>`).join("")}</div></div>
          ${slog}
          <div class="gd-card"><div class="gd-card-head"><div><div class="gd-card-title">${sub === "all" ? "Their own history" : "Who they banned"} (${rows.length})</div></div></div>
              <div class="bc-chips" style="margin-bottom:12px"><button type="button" data-ssub="who" class="${sub === "who" ? "on" : ""}">Who they banned</button><button type="button" data-ssub="all" class="${sub === "all" ? "on" : ""}">Their own history</button></div>
            <div class="bc-list">${rows.length ? rows.map(x => `<div class="bc-item"><div class="bc-item-top"><span class="bc-pill ${x.action}">${esc(x.action)}</span><b>${esc(x.username)}</b><span class="grow"></span><small>${esc(dayN(x.at))}</small></div><small>${esc(x.id)} · ${esc(x.label)} · ${x.proof ? "proof attached" : "no proof"}</small></div>`).join("") : `<div class="gd-empty"><i class="ti ti-list-details"></i>No actions yet.</div>`}</div></div>
          </div></div>`;
      }
      async function slogan(b, payload) {
        const S = md.st; if (S.busy) return; S.busy = true;
        try { await call("/api/site/slogan", payload, b); S.slogan = null; S.data = null; toast(payload.reset ? "Back to your default slogan." : "Saved. It shows on the website."); }
        catch (err) { toast(err.message, "error"); }
        S.busy = false; render();
      }

      function render() {
        const d = md.data; if (!d) return;
        // Leave and the Roblox/log settings now live in Settings. They still open from there.
        const tabs = [["ban", "gavel", "Ban Center"], ["check", "user-search", "Check player"], ["log", "list-details", "Ban log"], ["staff", "users", "Staff profiles"]]
          .concat(md.tab === "leave" ? [["leave", "beach", "Leave"]] : []).concat(md.tab === "set" && d.high ? [["set", "settings", "Settings"]] : []);
        if (!tabs.some(t => t[0] === md.tab)) md.tab = "ban";
        $m("bcTabs").innerHTML = tabs.map(t => `<button class="gd-tab${md.tab === t[0] ? " active" : ""}" data-t="${t[0]}"><i class="ti ti-${t[1]}"></i><span>${t[2]}</span></button>`).join("");
        $m("bcBody").innerHTML = md.tab === "ban" ? banHtml() : md.tab === "check" ? checkHtml() : md.tab === "log" ? logHtml() : md.tab === "leave" ? leaveHtml() : md.tab === "staff" ? staffHtml() : setHtml();
        { const on = md.tab === "staff" && document.querySelector("#stStrip .st-chip.on"); if (on && on.scrollIntoView) on.scrollIntoView({ inline: "center", block: "nearest" }); }
      }
      async function load() {
        md.codeOk = false; md.code = ""; md.cs = null; md.csAuto = false; md.csErr = ""; md.csVal = "";
        try { md.data = await call("/api/mod/state"); render(); }
        catch (err) { $m("bcBody").innerHTML = `<div class="gd-empty"><i class="ti ti-alert-circle"></i>${esc(err.message)}</div>`; }
      }
      window.sovaLoadMod = load;
      window.sovaOpenMod = function (tab, player) { if (tab) md.tab = tab; showAppView("mod"); if (player) { md.f.player = String(player); setTimeout(() => findPlayer(), 400); } };

      $m("bcTabs").addEventListener("click", e => { const b = e.target.closest("[data-t]"); if (b) { md.tab = b.dataset.t; md.games = null; render(); } });
      const body = $m("bcBody");
      body.addEventListener("input", e => {
        const t = e.target, f = md.f;
        if (t.id === "bcPlayer") { f.player = t.value; if (md.found) { md.found = null; if ($m("bcWho")) $m("bcWho").innerHTML = ""; } if ($m("bcSum")) $m("bcSum").innerHTML = sumHtml(); }
        else if (t.id === "bcReason") { f.reason = t.value; $m("bcSum").innerHTML = sumHtml(); }
        else if (t.id === "bcCode") { md.csVal = t.value.replace(/\D/g, "").slice(0, 6); if (t.value !== md.csVal) t.value = md.csVal; if (md.csVal.length === 6) checkCode($m("bcCodeGo")); }
        else if (t.id === "bcNewNote") (md.draft || (md.draft = {})).note = t.value;
        else if (t.id === "bcAltName") (md.draft || (md.draft = {})).alt = t.value;
        else if (t.id === "bcProof") f.proof = t.value;
        else if (t.id === "bcNote") f.note = t.value;
        else if (t.id === "bcDaysNum") { f.days = t.value; banSync(); }
        else if (t.id === "bcAlts") { f.alts = t.checked; banSync(); }
        else if (t.dataset.lv) md.lv[t.dataset.lv] = t.value;
        else if (t.id === "stSlogan") md.st.slogan = t.value;
        else if (t.id === "bcQ") { md.q = t.value; const pos = t.selectionStart; render(); const n = $m("bcQ"); n.focus(); try { n.setSelectionRange(pos, pos); } catch (_) { /* not a text field */ } }
        else if (t.dataset.gn) md.games[Number(t.dataset.gn)].name = t.value;
        else if (t.dataset.gi) md.games[Number(t.dataset.gi)].id = t.value.replace(/\D/g, "");
      });
      body.addEventListener("change", e => {
        const t = e.target;
        if (t.id === "bcFa") { md.fa = t.value; render(); }
        else if (t.id === "stPick") { if (t.value) { md.st.slogan = t.value; render(); } }
        else if (t.dataset.loaApprove != null) md.data.cfg.loaApprove = t.checked;
        else if (t.dataset.ch) md.data.cfg[t.dataset.ch] = t.value;
      });
      body.addEventListener("keydown", e => { if (e.key === "Enter" && e.target.id === "bcPlayer") { e.preventDefault(); findPlayer($m("bcFind")); } if (e.key === "Enter" && e.target.id === "bcCode") { e.preventDefault(); checkCode($m("bcCodeGo")); } });
      body.addEventListener("click", async e => {
        const b = e.target.closest("button"); if (!b) return;
        const f = md.f;
        if (b.id === "bcCodeGo") return checkCode(b);
        if (b.id === "bcCodeSend") return sendCode(b, false);
        if (b.dataset.codeset) { try { md.data = await call("/api/mod/code/setting", { on: b.dataset.codeset === "on" }, b); toast(md.data.codeOn ? "The Ban Center code is on." : "The Ban Center code is off."); } catch (err) { toast(err.message, "error"); } return render(); }
        if (b.id === "bcFind") return findPlayer(b);
        if (b.dataset.chk) { f.player = b.dataset.chk; return findPlayer(b); }
        if (b.dataset.ptab) { md.ptab = b.dataset.ptab; return render(); }
        if (b.dataset.banthis) { f.player = md.found.player.name; md.tab = "ban"; return render(); }
        if (b.dataset.watch) {
          try { const on = b.dataset.watch === "1", d2 = await call("/api/mod/watch", { player: md.found.player.id, on }, b); md.found = d2; const w = (md.data.watched || []).filter(x => String(x.id) !== String(d2.player.id)); if (on) w.push({ id: d2.player.id, name: d2.player.name }); md.data.watched = w; render(); toast(on ? "Saved to Special interest." : "Removed from Special interest."); } catch (err) { toast(err.message, "error"); }
          return;
        }
        if (b.dataset.rate) { const dr = md.draft || (md.draft = {}); const cur = dr.rate != null ? dr.rate : md.found.profile.mine; dr.rate = cur === Number(b.dataset.rate) ? 0 : Number(b.dataset.rate); return render(); }
        if (b.dataset.tag) { const dr = md.draft || (md.draft = {}); const cur = (dr.tags || md.found.profile.tags).slice(); const i = cur.indexOf(b.dataset.tag); if (i < 0) cur.push(b.dataset.tag); else cur.splice(i, 1); dr.tags = cur; return render(); }
        const act = async (path, bd, msg) => { try { const d = await call(path, Object.assign({ player: md.found.player.id }, bd), b); md.found = d; md.draft = null; render(); if (msg) toast(msg); } catch (err) { toast(err.message, "error"); } };
        if (b.id === "bcRateSave") { const dr = md.draft || {}; return act("/api/mod/rate", { rating: dr.rate != null ? dr.rate : md.found.profile.mine, tags: dr.tags || md.found.profile.tags }, "Rating saved."); }
        if (b.id === "bcNoteAdd") { const v = ((md.draft || {}).note || "").trim(); if (!v) { toast("Write the note first.", "error"); return; } return act("/api/mod/note", { text: v }, "Note added."); }
        if (b.dataset.nrm) return act("/api/mod/note", { remove: b.dataset.nrm }, "Note removed.");
        if (b.id === "bcAltAdd") { const v = ((md.draft || {}).alt || "").trim(); if (!v) { toast("Type the alt username or ID.", "error"); return; } return act("/api/mod/alt", { alt: v }, "Alt linked as suspected."); }
        if (b.dataset.altst) return act("/api/mod/alt", { id: b.dataset.altst, status: b.dataset.v }, "Updated.");
        if (b.dataset.altrm) { if (!await sovaConfirm("Remove this alt link?")) return; return act("/api/mod/alt", { id: b.dataset.altrm, remove: true }, "Alt link removed."); }
        if (b.dataset.a) { f.action = b.dataset.a; return banSync(); }
        if (b.dataset.d) { f.days = Number(b.dataset.d); $m("bcDaysNum").value = f.days; return banSync(); }
        if (b.dataset.r) { f.reason = f.reason.trim() ? f.reason : b.dataset.r + ": "; if (!f.reason.startsWith(b.dataset.r)) f.reason = b.dataset.r + ": " + f.reason; const ta = $m("bcReason"); ta.value = f.reason; ta.focus(); return banSync(); }
        if (b.dataset.g) { const all = md.data.games.map(g => g.id); let cur = f.games || all.slice(); cur = cur.includes(b.dataset.g) ? cur.filter(x => x !== b.dataset.g) : cur.concat(b.dataset.g); if (!cur.length) { toast("Pick at least one game.", "error"); return; } f.games = cur.length === all.length ? null : cur; return banSync(); }
        if (b.id === "bcGo") return submitBan(b);
        if (b.hasAttribute("data-copy-last")) return copy(lastText(), b);
        if (b.hasAttribute("data-copy-ids")) return copy(lastEntries().map(e => e.robloxId).join(", "), b);
        if (b.hasAttribute("data-bcdone")) { md.last = null; md.lastAll = null; render(); const i = $m("bcPlayer"); if (i) i.focus(); return; }
        if (b.dataset.copy) { const all = md.data.bans.concat(md.found ? md.found.history : []); const x = all.find(y => y.id === b.dataset.copy); if (x) copy(x.text, b); return; }
        if (b.id === "bcMine") { md.mine = !md.mine; return render(); }
        if (b.dataset.st) { md.st.sel = b.dataset.st; md.st.slogan = null; return render(); }
        if (b.dataset.ssub) { md.st.sub = b.dataset.ssub; return render(); }
        if (b.dataset.sl) {
          const dd = md.st.data, inp = $m("stSlogan");
          if (b.dataset.sl === "random") { const q = dd.defaults[Math.floor(Math.random() * dd.defaults.length)]; md.st.slogan = q; return render(); }
          if (b.dataset.sl === "reset") return slogan(b, { reset: true });
          return slogan(b, { text: inp ? inp.value : "" });
        }
        if (b.id === "bcLeaveGo") {
          try { const d = await call("/api/mod/loa/new", md.lv, b); md.data = d; md.lv = { role: "", duration: "", returnDate: "", reason: "" }; render(); toast(d.done.posted ? "Sent. The bot posts it in the leave channel." : "Saved."); }
          catch (err) { toast(err.message, "error"); }
          return;
        }
        if (b.dataset.back) {
          if (!await sovaConfirm("Mark this leave as finished?")) return;
          try { md.data = await call("/api/mod/loa/answer", { id: b.dataset.back, back: true }, b); render(); toast("Welcome back."); } catch (err) { toast(err.message, "error"); }
          return;
        }
        if (b.dataset.more) return openExtend(b.dataset.more);
        if (b.id === "bcGameAdd") { if (md.games.length >= 12) return; md.games.push({ id: "", name: "" }); return render(); }
        if (b.dataset.gx) { md.games.splice(Number(b.dataset.gx), 1); return render(); }
        if (b.dataset.gt) {
          const g = md.games[Number(b.dataset.gt)];
          try { const r = await call("/api/mod/test", { game: g.id }, b); toast(r.ok ? "Connected. SOVA can ban in " + g.name + "." : (r.error || "Not connected."), r.ok ? "ok" : "error"); } catch (err) { toast(err.message, "error"); }
          return;
        }
        if (b.id === "bcSave") {
          const c = md.data.cfg;
          try { md.data = await call("/api/mod/settings", { banCh: c.banCh, tbanCh: c.tbanCh, unbanCh: c.unbanCh, loaCh: c.loaCh, loaApprove: !!c.loaApprove, games: md.games.filter(g => g.id || g.name) }, b); md.games = null; render(); toast("Settings saved."); }
          catch (err) { toast(err.message, "error"); }
        }
      });
    })();
</script>
