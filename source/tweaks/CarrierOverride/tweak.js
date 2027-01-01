// Carrier Override: live cellular-entry hooks, never generic status-bar text.
// Persistent mode is handled by the app-side archive API and is independent
// of this live path. No generic clock/status text view is touched.
let primaryEntry = null, secondaryEntry = null;
let cached = new WeakMap();
let live = false;

function nameFor(base) {
  return base || null;
}
function textEntry(entry, base) {
  if (!entry || !base) return entry;
  const shown = nameFor(base);
  // iOS 27's live cellular entry exposes stringValue/crossfadeString through
  // KVC; it does not expose setString:/setCrossfadeString: setters.
  try { entry.setValue_forKey_(shown, "stringValue"); } catch (e) { }
  try { entry.setValue_forKey_(shown, "string"); } catch (e) { }
  try { entry.setValue_forKey_(shown, "crossfadeString"); } catch (e) { }
  return entry;
}
function replacement(entry, base, slot) {
  if (!entry || !base) return entry;
  const old = cached.get(entry);
  if (old && old.base === base) {
    if (slot === "primary") primaryEntry = old;
    else secondaryEntry = old;
    return old.entry;
  }
  let copy = entry;
  try { const made = entry.copy(); if (made) copy = made; } catch (e) { }
  const result = { entry: copy, base };
  cached.set(entry, result);
  if (slot === "primary") primaryEntry = result;
  else secondaryEntry = result;
  return textEntry(copy, base);
}
function repaint() {
  if (!live) return;
  if (primaryEntry) textEntry(primaryEntry.entry, primaryEntry.base);
  if (secondaryEntry) textEntry(secondaryEntry.entry, secondaryEntry.base);
  // Ask only cellular item views to lay out; the clock and generic string
  // views are deliberately excluded.
  for (const view of views("_UIStatusBarCellularItem")) {
    try { view.setNeedsLayout(); } catch (e) { }
  }
}
function configure(enabled) {
  live = enabled === false ? false : (pref("mode") || "Live") === "Live";
  if (!live) { primaryEntry = null; secondaryEntry = null; cached = new WeakMap(); return; }
  cached = new WeakMap();
  if (primaryEntry) primaryEntry.base = pref("primary") || "";
  if (secondaryEntry) secondaryEntry.base = pref("secondary") || "";
  repaint();
}

// These getters are the live iOS 27 data path. Returning a copy preserves all
// live signal/type fields and changes only the carrier text for this render.
hook("STStatusBarData", "cellularEntry", (self, orig) => {
  const entry = orig();
  return live ? replacement(entry, pref("primary") || "", "primary") : entry;
});
hook("STStatusBarData", "secondaryCellularEntry", (self, orig) => {
  const entry = orig();
  return live ? replacement(entry, pref("secondary") || "", "secondary") : entry;
});

// Mutable data is what SpringBoard uses while assembling a new status snapshot.
// Hook the correct owner class, not STStatusBarData (which is immutable).
hook("STMutableStatusBarData", "setCellularEntry:", (self, orig, entry) => {
  return orig(live ? replacement(entry, pref("primary") || "", "primary") : entry);
});
hook("STMutableStatusBarData", "setSecondaryCellularEntry:", (self, orig, entry) => {
  return orig(live ? replacement(entry, pref("secondary") || "", "secondary") : entry);
});

configure();
onPrefs(() => configure());
onSwitch(on => configure(!!on));
