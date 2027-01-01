// 2nd as a script that lives in SpringBoard and needs jinsb no more (jinsb/Resident.m). Tweak.x is the same tweak inside
// jinsb: it takes over where this one does not start. Settings: Prefs.m.
const VIEW = "STUIStatusBarStringView", WEIGHTS = { Regular: 0, Medium: 0.23, Semibold: 0.3, Bold: 0.4 };
// The short time as the status bar writes it: "17:48", "5:48 PM", "17.48", in any digits. Nothing else may be in the text.
const CLOCK = /^[\p{L}.\p{Z}]{0,8}\p{Nd}{1,2}[:.]\p{Nd}{2}([:.]\p{Nd}{2})?[\p{L}.\p{Z}]{0,8}$/u;
const isClock = text => typeof text === "string" && text.length >= 4 && text.length <= 20 && CLOCK.test(text);
const time = cls("NSDateFormatter").alloc().init(), day = cls("NSDateFormatter").alloc().init(), clocks = cls("NSHashTable").weakObjectsHashTable();
day.setLocale_(cls("NSLocale").autoupdatingCurrentLocale());
let theirs = "", style = null, shown = "", minute = -1, cached = null, cachedAt = -1;
let secondsShown = false, dateShowsSeconds = false, timeAttributes, dayAttributes;
let dateLine = null, dateUpdated = -1, previousDate = null;
let stopRefresh = null;
const size = (key, other) => { const n = Number(pref(key)); return n >= 4 ? n : other; };
const line = (text, attributes) => cls("NSAttributedString").alloc().initWithString_attributes_(text, attributes);
const newline = cls("NSAttributedString").alloc().initWithString_("\n");
function configure() {
  const hourFormat = pref("timeFormat") || "HH:mm", dateFormat = pref("dateFormat") || "E dd/MM/yyyy";
  dateShowsSeconds = /[sSA]/.test(dateFormat);
  secondsShown = dateShowsSeconds || /[sSA]/.test(hourFormat);
  time.setDateFormat_(hourFormat); day.setDateFormat_(dateFormat);
  const weight = WEIGHTS[pref("timeWeight")], Font = cls("UIFont");
  timeAttributes = { NSFont: Font.systemFontOfSize_weight_(size("timeSize", 15), weight === undefined ? 0.3 : weight) };
  dayAttributes = { NSFont: Font.systemFontOfSize_weight_(size("dateSize", 8), 0) };
  cached = null; cachedAt = -1; dateLine = null; dateUpdated = -1; previousDate = null;
}
function build(timestamp = Date.now()) {
  const at = Math.floor(timestamp / (secondsShown ? 1000 : 60000));
  if (cached && at === cachedAt) return cached;
  const now = cls("NSDate").dateWithTimeIntervalSince1970_(timestamp / 1000);
  const both = cls("NSMutableAttributedString").alloc().init();
  both.appendAttributedString_(line(time.stringFromDate_(now), timeAttributes));
  both.appendAttributedString_(newline);
  const datePeriod = Math.floor(timestamp / (dateShowsSeconds ? 1000 : 60000));
  if (datePeriod !== dateUpdated || !dateLine) {
    const text = day.stringFromDate_(now);
    if (text !== previousDate || !dateLine) { previousDate = text; dateLine = line(text, dayAttributes); }
    dateUpdated = datePeriod;
  }
  both.appendAttributedString_(dateLine);
  cachedAt = at; cached = both; return both;
}
function show(view, text) {
  const tracked = clocks.containsObject_(view);
  if (!tracked) {
    view.setTextAlignment_(1); view.setNumberOfLines_(2); clocks.addObject_(view);
  }
  const formatted = text || build();
  if (tracked && !text) {
    const current = view.attributedText();
    if (current && current.isEqualToAttributedString_(formatted)) return;
  }
  view.setAttributedText_(formatted);
}
function adopt() { for (const view of views(VIEW)) { const text = view.text(); if (isClock(text)) { theirs = text; show(view); } } }        // the clocks on screen
function tick(always) {
  const timestamp = Date.now(), now = Math.floor(timestamp / 60000);
  if (!always && now === minute && !secondsShown) return;
  minute = now;
  const text = build(timestamp), plain = text.string(); if (!always && plain === shown) return; shown = plain;
  for (const view of clocks.allObjects()) if (view.window()) view.setAttributedText_(text);
}
function scheduleRefresh() {
  if (stopRefresh) stopRefresh();
  if (secondsShown) {
    stopRefresh = every(1, () => tick(false));
    return;
  }
  const untilNextMinute = (60000 - Date.now() % 60000) / 1000;
  stopRefresh = every(untilNextMinute, () => {
    scheduleRefresh();
    tick(false);
  });
}

const must = (sel, fn) => { if (!hook(VIEW, sel, fn)) throw new Error("no " + sel); };
// The style would give both lines the status bar's large font.
must("applyStyleAttributes:", (self, orig, attributes) => { if (!clocks.containsObject_(self)) { const text = self.text(); if (!isClock(text) && !(text && text.includes("\n"))) { orig(); return; } } if (attributes) style = attributes; });
must("setText:", (self, orig, text) => { if (isClock(text)) { theirs = text; show(self); } else orig(); });
// The clock of the iPhone Duo is an attributed string. Our own two lines come through here too, and pass.
must("setAttributedText:", (self, orig, text) => { const plain = text ? text.string() : null; if (isClock(plain)) { theirs = plain; show(self); } else orig(); });
must("didMoveToWindow", (self, orig) => { orig(); if (self.window() && self.numberOfLines() === 2) self.setAttributedText_(build()); });
function startClock() { configure(); adopt(); tick(true); scheduleRefresh(); }
startClock(); onPrefs(() => { configure(); tick(true); scheduleRefresh(); });
onSwitch(on => {
  if (on) { startClock(); return; }
  if (stopRefresh) { stopRefresh(); stopRefresh = null; }
  for (const view of clocks.allObjects()) { view.setNumberOfLines_(1); view.setText_(theirs); if (style) view.applyStyleAttributes_(style); } clocks.removeAllObjects();
});
