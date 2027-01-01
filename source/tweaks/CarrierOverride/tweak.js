// Carrier Override: cheap live hooks, one optional timer, no polling.
const primary = new Set(), secondary = new Set();
let phase = 0, stopAnimation = null, live = false;

function nameFor(base) {
  if (!base) return null;
  if (!pref("animate")) return base;
  const chars = Array.from(base), at = phase % chars.length;
  return at ? chars.slice(at).join("") + " " + chars.slice(0, at).join("") : base;
}
function setEntry(entry, base) {
  if (!entry || !base) return;
  const shown = nameFor(base);
  try { entry.setString_(shown); entry.setCrossfadeString_(shown); } catch (e) { }
}
function refresh() {
  if (!live) return;
  const p = pref("primary") || "", s = pref("secondary") || "";
  for (const entry of primary) setEntry(entry, p);
  for (const entry of secondary) setEntry(entry, s);
}
function configure() {
  // Keep the live path armed even in Persistent mode. That is the deliberate
  // compatibility fallback on an older jinsb build where the action API is not
  // present; after a successful archive write it also keeps the current screen
  // responsive until the user resprings.
  live = true;
  if (stopAnimation) { stopAnimation(); stopAnimation = null; }
  if (live && pref("animate") && ((pref("primary") || "").length || (pref("secondary") || "").length)) {
    const seconds = Math.max(0.4, Number(pref("interval")) || 1.2);
    stopAnimation = every(seconds, () => { phase++; refresh(); });
  }
  refresh();
}

// Capture the two slots once SpringBoard publishes its status data. There is
// no timer in the normal/static case; subsequent stock updates are intercepted
// by the two string setters below.
hook("STStatusBarData", "setCellularEntry:", (self, orig, entry) => {
  if (entry) primary.add(entry);
  orig(entry); refresh();
});
hook("STStatusBarData", "setSecondaryCellularEntry:", (self, orig, entry) => {
  if (entry) secondary.add(entry);
  orig(entry); refresh();
});
hook("STStatusBarDataCellularEntry", "setString:", (self, orig, value) => {
  if (live) {
    if (primary.has(self)) value = nameFor(pref("primary") || "") || value;
    else if (secondary.has(self)) value = nameFor(pref("secondary") || "") || value;
  }
  orig(value);
});
hook("STStatusBarDataCellularEntry", "setCrossfadeString:", (self, orig, value) => {
  if (live) {
    if (primary.has(self)) value = nameFor(pref("primary") || "") || value;
    else if (secondary.has(self)) value = nameFor(pref("secondary") || "") || value;
  }
  orig(value);
});
configure();
onPrefs(configure);
onSwitch(configure);
