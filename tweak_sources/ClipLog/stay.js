// ClipLog as a script that lives in SpringBoard and needs jinsb no more (jinsb/Resident.m). Tweak.x is the same tweak inside
// jinsb: it takes over where SpringBoard may not write into jinsb's folder. Both keep the same list: Library/ClipLog of jinsb,
// history.plist and one file per image.
let application = null;
const app = () => application || (application = cls("UIApplication").sharedApplication()), files = cls("NSFileManager").defaultManager(), home = () => String(pref("_documents")).replace(/\/Documents$/, "/Library/ClipLog"), TAG = 0x434C47; let folder = home();
if (!files.createDirectoryAtPath_withIntermediateDirectories_attributes_error_(folder, true, null, null) || !files.isWritableFileAtPath_(folder)) throw new Error("the folder of the list cannot be written from here");
const safe = (what, fn) => { try { return fn(); } catch (e) { log(what + ": " + e); } };

// ---- the list ---- an entry: { text, date } or { file, type, size, date }
const stored = cls("NSDictionary").dictionaryWithContentsOfFile_(folder + "/history.plist") || {}; let recent = stored.recents || [], kept = stored.favorites || [];
const pathOf = e => folder + "/" + String(e.file).split("/").pop(), drop = e => { if (e.file) files.removeItemAtPath_error_(pathOf(e), null); };
const historyQueue = cls("NSOperationQueue").alloc().init(); historyQueue.setMaxConcurrentOperationCount_(1);
let historySnapshot = null, historyPending = null, historyWrite = null, historySaveTimer = null, historySerial = 0;
function startHistoryWrite() {
  if (historyWrite || !historyPending) return;
  const data = historyPending; historyPending = null;
  const destination = folder + "/history.plist", temp = folder + "/history." + (++historySerial) + ".partial";
  if (!files.createFileAtPath_contents_attributes_(temp, null, null)) { log("the history could not be staged"); return; }
  const handle = cls("NSFileHandle").fileHandleForWritingAtPath_(temp);
  if (!handle) { files.removeItemAtPath_error_(temp, null); log("the history could not be opened"); return; }
  const job = { temp, handle, op: operation(handle, "writeData:", data), waits: 0 }; historyWrite = job; historyQueue.addOperation_(job.op);
  function check() {
    if (historyWrite !== job) return;
    if (!job.op.isFinished()) { awaitOperation(job, check); return; }
    try {
      handle.closeFile();
      files.removeItemAtPath_error_(destination, null);
      if (!files.moveItemAtPath_toPath_error_(temp, destination, null)) log("the history could not be committed");
    } catch (e) { files.removeItemAtPath_error_(temp, null); log("history: " + e); }
    historyWrite = null; startHistoryWrite();
  }
  awaitOperation(job, check);
}
function save() {
  historySnapshot = { recents: recent.slice(), favorites: kept.slice() };
  if (historySaveTimer) return;
  historySaveTimer = deferClipboard(0.05, () => {
    historySaveTimer = null;
    const snapshot = historySnapshot;
    historySnapshot = null;
    if (!snapshot) return;
    try {
      const d = cls("NSPropertyListSerialization").dataWithPropertyList_format_options_error_(snapshot, 200, 0, null);
      historyPending = d; startHistoryWrite();
    } catch (e) { historySnapshot = snapshot; log("history: " + e); }
  });
}
function pauseHistory() {
  const dirty = historySnapshot || historyPending || historyWrite;
  if (historySaveTimer) historySaveTimer();
  historySaveTimer = null;
  historyPending = null;
  const job = historyWrite;
  historyWrite = null;
  if (dirty) historySnapshot = { recents: recent.slice(), favorites: kept.slice() };
  if (!job) return;
  if (job.cancelTimer) job.cancelTimer();
  if (job.op) job.op.cancel();
  historyQueue.addOperation_(operation(job.handle, "closeFile", null));
  files.removeItemAtPath_error_(job.temp, null);
}
function trim() {
  const most = Number(pref("items")) >= 10 ? Number(pref("items")) : 100; let images = 0;
  recent = recent.filter((e, i) => { if (e.file) images++; if (i < most && !(e.file && images > 40)) return true; drop(e); return false; });
}
const same = (a, b) => a.file ? !!b.file && Number(a.size) === Number(b.size) && files.contentsEqualAtPath_andPath_(pathOf(a), pathOf(b)) : !b.file && a.text === b.text;
function add(e) {
  if (kept.some(k => same(e, k))) { drop(e); return; } recent = recent.filter(k => { if (!same(e, k)) return true; drop(k); return false; });
  e.date = new Date(); recent.unshift(e); trim(); save(); if (open) table.reloadData();
}

// ---- the pasteboard ----
// What was copied may only be promised: SpringBoard then waits for the app that copied it. And iOS may ask the user first ("Allow
// Paste"), which takes as long as they like. So nothing of it is read on the main thread: an operation queue does it, and its
// result is looked for from time to time, for two minutes.
const KINDS = [["com.compuserve.gif", "gif"], ["public.png", "png"], ["public.jpeg", "jpg"], ["public.heic", "heic"], ["org.webmproject.webp", "webp"], ["public.tiff", "tiff"]], board = () => cls("UIPasteboard").generalPasteboard();
// iOS's question comes from the process "pasted" as an alert of SpringBoard. With the setting "allow" it is answered here and not
// shown - only the one for a read of ours: one answer per read, within 5 seconds. What other apps ask is always shown.
let asked = 0;
if (!hook("SBAlertItemsController", "activateAlertItem:", (self, orig, item) => {
  const how = String(pref("allow")), answer = how === "Always allow" ? 1 : how === "Never allow" ? 0 : -1;
  if (answer < 0 || Date.now() - asked > 5000 || !item || !item.isKindOfClass_(cls("SBUserNotificationAlert")) || String(item.valueForKey_("alertSource")) !== "pasted") return orig();
  asked = 0; after(0, () => { item._sendResponseAndCleanUp_(answer); log(answer ? "the paste was allowed" : "the paste was not allowed"); });
})) log("iOS's question cannot be answered here");
const readQueue = cls("NSOperationQueue").alloc().init(), writeQueue = cls("NSOperationQueue").alloc().init();
readQueue.setMaxConcurrentOperationCount_(2);
writeQueue.setMaxConcurrentOperationCount_(1);
let seen = -1, reading = null, writing = null, nextImage = null, lookupTimer = null;
const delays = [0.2, 0.4, 0.8, 1.6, 2];
const deferClipboard = typeof idleAfter === "function" ? idleAfter : after;
function operation(target, selector, arg) {
  return cls("NSInvocationOperation").alloc().initWithTarget_selector_object_(target, selector, arg);
}
function awaitOperation(job, check) {
  job.cancelTimer = deferClipboard(delays[Math.min(job.waits++, delays.length - 1)], () => {
    job.cancelTimer = null;
    safe("clipboard operation", check);
  });
}
function cancelRead() {
  const job = reading;
  reading = null;
  if (!job) return;
  if (job.cancelTimer) job.cancelTimer();
  if (job.op) job.op.cancel();
}
function fetch(selector, arg, use) {
  cancelRead();
  const job = { change: seen, until: Date.now() + 30000, waits: 0 };
  reading = job;
  function check() {
    if (reading !== job || job.change !== seen) return;
    if (!job.op && readQueue.operationCount() < 2) {
      job.op = operation(board(), selector, arg);
      asked = Date.now();
      readQueue.addOperation_(job.op);
      job.waits = 0;
    }
    if (job.op && job.op.isFinished()) {
      reading = null;
      safe("pasteboard", () => use(job.op.result()));
    } else if (Date.now() < job.until) {
      awaitOperation(job, check);
    } else {
      cancelRead();
      log("clipboard read timed out");
    }
  }
  safe("pasteboard", check);
}
function cancelWrite() {
  const job = writing;
  writing = null;
  nextImage = null;
  if (!job) return;
  if (job.cancelTimer) job.cancelTimer();
  if (job.op) job.op.cancel();
  // A write already running finishes against the unlinked temporary file.
  files.removeItemAtPath_error_(job.partial, null);
}
function writeImage() {
  if (writing || !nextImage) return;
  const { entry, data } = nextImage;
  nextImage = null;
  const path = pathOf(entry), job = { partial: path + ".partial", waits: 0 };
  writing = job;
  try {
    if (!files.createFileAtPath_contents_attributes_(job.partial, null, null)) throw new Error("could not create the temporary image");
    const handle = cls("NSFileHandle").fileHandleForWritingAtPath_(job.partial);
    if (!handle) throw new Error("could not open the temporary image");
    job.op = operation(handle, "writeData:", data);
    writeQueue.addOperation_(job.op);

    function check() {
      if (writing !== job) return;
      if (!job.op.isFinished()) { awaitOperation(job, check); return; }
      try {
        handle.closeFile();
        const attributes = files.attributesOfItemAtPath_error_(job.partial, null);
        const complete = attributes && Number(attributes.NSFileSize) === entry.size;
        if (complete && files.moveItemAtPath_toPath_error_(job.partial, path, null)) {
          add(entry);
          log("image, " + Math.round(entry.size / 1024) + " KB");
        } else {
          files.removeItemAtPath_error_(job.partial, null);
          log("the clipboard image could not be saved");
        }
      } catch (e) {
        files.removeItemAtPath_error_(job.partial, null);
        log("clipboard image: " + e);
      } finally {
        writing = null;
        writeImage();
      }
    }
    awaitOperation(job, check);
  } catch (e) {
    writing = null;
    files.removeItemAtPath_error_(job.partial, null);
    log("clipboard image: " + e);
  }
}
function takeImage(type, ending) {
  fetch("dataForPasteboardType:", type, data => {
    const size = data ? Number(data.length()) : 0;
    if (!size || size > 30000000) { log("image left out (" + size + " bytes)"); return; }
    const identity = cls("NSUUID").UUID().UUIDString();
    nextImage = { entry: { file: Date.now() + "-" + identity + "." + ending, type, size }, data };
    writeImage();
  });
}
function look() {
  safe("pasteboard", () => {
    const pb = board(), n = pb.changeCount(); if (n === seen) return; cancelRead(); seen = n; const types = pb.pasteboardTypes() || []; if (!types.length) return;
    if (types.some(t => /(Concealed|Transient)Type$/.test(t))) return;            // a password manager asks not to keep it
    const image = pref("images") && KINDS.find(k => types.includes(k[0])); if (image) takeImage(...image); else fetch("string", null, s => { if (typeof s === "string" && s.length && s.length < 100000) add({ text: s }); });
  });
}
// A burst of pasteboard notifications starts just one lookup. A notification can arrive before the count changes.
function copied() {
  if (pref("late") || lookupTimer) return;
  const previous = seen, retry = [0.12, 0.3, 0.7, 2];
  function check(index) {
    lookupTimer = null;
    if (pref("late")) return;
    look();
    if (seen === previous && index + 1 < retry.length) {
      lookupTimer = deferClipboard(retry[index + 1], () => check(index + 1));
    }
  }
  lookupTimer = deferClipboard(retry[0], () => check(0));
}
// ---- the panel ----
let window = null, panel = null, table = null, open = false, screen = [0, 0], turned = 1, turn = 0; const thumbs = cls("NSCache").alloc().init(); thumbs.setCountLimit_(60);
const color = name => cls("UIColor")[name](), entries = section => section ? recent : kept, sizeOf = b => [b[2], b[3]];
function sceneNow() {                            // SpringBoard's scene on the display in use
  try { const s = app().windowSceneManager().activeDisplayWindowScene(); if (s) return s; } catch (e) { }
  const all = (app().connectedScenes().allObjects() || []).filter(s => s.isKindOfClass_(cls("UIWindowScene"))); return all.find(s => s.activationState() === 0) || all[0] || null;
}
function orientation() { let o = 1; try { o = Number(app().activeInterfaceOrientation()); } catch (e) { } return o >= 1 && o <= 4 ? o : 1; }
// A window made here does not turn with the interface: its frame is always that of the upright display. A rectangle of the
// interface (whose size is s) as such a frame:
function fixed([x, y, w, h], s, o) {
  const dx = x + w / 2 - s[0] / 2, dy = y + h / 2 - s[1] / 2, side = o >= 3, [cx, cy] = o === 2 ? [-dx, -dy] : o === 3 ? [-dy, dx] : o === 4 ? [dy, -dx] : [dx, dy], [W, H] = side ? [s[1], s[0]] : s, [a, b] = side ? [h, w] : [w, h];
  return [W / 2 + cx - a / 2, H / 2 + cy - b / 2, a, b];
}
const measure = () => [Math.min(screen[0], 480), Math.round(screen[1] * 0.55)], place = shown => { const [W, H] = measure(); return fixed([(screen[0] - W) / 2, screen[1] - (shown ? H : 0), W, H], screen, turned); };
function lay() {                                 // the panel in its window, turned as the interface is
  const [W, H] = measure(), side = turned >= 3, angle = [0, 0, Math.PI, Math.PI / 2, -Math.PI / 2][turned], c = Math.cos(angle), s = Math.sin(angle);
  panel.setTransform_([1, 0, 0, 1, 0, 0]); panel.setBounds_([0, 0, W, H]); panel.setCenter_(side ? [H / 2, W / 2] : [W / 2, H / 2]); panel.setTransform_([c, s, -s, c, 0, 0]);
}
function slide(frame, seconds) { const V = cls("UIView"); V.beginAnimations_context_(null, null); V.setAnimationDuration_(seconds); window.setFrame_(frame); V.commitAnimations(); }
function close() {
  if (!open) return;
  open = false;
  const closingTurn = ++turn;
  slide(place(false), 0.25);
  after(0.3, () => { if (!open && closingTurn === turn) window.setHidden_(true); });
}
function watch(mine) {                           // while it is open the phone may be turned
  after(0.4, () => {
    if (!open || mine !== turn) return;
    safe("turn", () => {
      const scene = sceneNow();
      if (scene && !scene.isEqual_(window.windowScene())) {
        open = false;
        window.setHidden_(true);
        return;
      }
      const size = scene ? sizeOf(scene.screen().bounds()) : screen, nextOrientation = orientation();
      if (nextOrientation !== turned || size[0] !== screen[0] || size[1] !== screen[1]) {
        screen = size;
        turned = nextOrientation;
        window.setFrame_(place(true));
        lay();
      }
    });
    if (open && mine === turn) watch(mine);
  });
}
function build(scene) {
  const [W, H] = measure(); window = cls("UIWindow").alloc().initWithWindowScene_(scene); window.setWindowLevel_(1101); window.setTag_(TAG); window.setBackgroundColor_(color("clearColor")); window.setClipsToBounds_(true); window.layer().setCornerRadius_(22);
  panel = Panel.alloc().initWithFrame_([0, 0, W, H]); window.addSubview_(panel);
  const back = cls("UIVisualEffectView").alloc().initWithEffect_(cls("UIBlurEffect").effectWithStyle_(8)); back.setFrame_([0, 0, W, H]); back.setAutoresizingMask_(18); panel.addSubview_(back);      // (8: the material of the system)
  const header = cls("UIView").alloc().initWithFrame_([0, 0, W, 54]); header.setAutoresizingMask_(2); panel.addSubview_(header);
  const grip = cls("UIView").alloc().initWithFrame_([W / 2 - 20, 7, 40, 5]); grip.setBackgroundColor_(color("tertiaryLabelColor")); grip.layer().setCornerRadius_(2.5); grip.setAutoresizingMask_(5); header.addSubview_(grip);
  const title = cls("UILabel").alloc().initWithFrame_([18, 18, 200, 28]); title.setText_("ClipLog"); title.setFont_(cls("UIFont").boldSystemFontOfSize_(20)); header.addSubview_(title);
  const x = cls("UIButton").buttonWithType_(7); x.setFrame_([W - 46, 16, 30, 30]); x.setAutoresizingMask_(1); x.addTarget_action_forControlEvents_(panel, "cl_close:", 64); header.addSubview_(x);
  const down = cls("UISwipeGestureRecognizer").alloc().initWithTarget_action_(panel, "cl_close:"); down.setDirection_(8); header.addGestureRecognizer_(down);
  table = cls("UITableView").alloc().initWithFrame_style_([0, 54, W, H - 54], 0); table.setAutoresizingMask_(18); table.setBackgroundColor_(color("clearColor")); table.setRowHeight_(64); table.setLayoutMargins_([0, 18, 0, 18]); table.setDataSource_(panel); table.setDelegate_(panel); panel.addSubview_(table);
}
function ready() { if (panel) return true; const scene = sceneNow(); if (!scene) return false; screen = sizeOf(scene.screen().bounds()); turned = orientation(); build(scene); window.setFrame_(place(false)); return true; }
function show() {
  if (open) { close(); return; } look(); const scene = sceneNow(); if (!scene || !ready()) { log("no scene for the panel"); return; }
  screen = sizeOf(scene.screen().bounds()); turned = orientation(); if (!scene.isEqual_(window.windowScene())) window.setWindowScene_(scene);
  window.setFrame_(place(false)); lay(); table.reloadData(); window.setHidden_(false); open = true; watch(++turn); slide(place(true), 0.3);
}

// ---- an entry is chosen ----
const C = __jinsb.tools.C; let client = 0n; const pressed = new Set();
function key(usage, down) {                      // Command-V from SpringBoard into the field that still has the keyboard
  const allocator = C("CFAllocatorGetDefault"); if (!client) client = C("IOHIDEventSystemClientCreate", allocator); if (!client) return;       // (kept: one that is let go takes its events along)
  const e = C("IOHIDEventCreateKeyboardEvent", allocator, C("mach_absolute_time"), 7n, BigInt(usage), BigInt(down), 0n); if (!e) { log("no key event"); return; }
  C("IOHIDEventSetSenderID", e, 0x8000000817319375n); C("IOHIDEventSystemClientDispatchEvent", client, e); C("CFRelease", e); if (down) pressed.add(usage); else pressed.delete(usage);
}
const paste = () => [[0xE3, 1], [0x19, 1], [0x19, 0], [0xE3, 0]].forEach(([usage, down], i) => after(0.02 + i * 0.04, () => safe("paste", () => key(usage, down))));
function pick(e) {
  const pb = board(); if (!e.file) pb.setString_(e.text);
  else {
    const path = pathOf(e), data = cls("NSData").dataWithContentsOfFile_(path), n = data ? Number(data.length()) : 0;
    if (n && n <= 0x40000) pb.setData_forPasteboardType_(data, e.type);
    else if (e.type !== "com.compuserve.gif") { const image = cls("UIImage").imageWithContentsOfFile_(path); if (image) pb.setImage_(image); }       // (a provider would add the file's address, and some apps paste that)
    else pb.setItemProviders_([cls("NSItemProvider").alloc().initWithContentsOfURL_(cls("NSURL").fileURLWithPath_(path))]);
  }
  seen = pb.changeCount();
}
function thumb(e) {
  let t = thumbs.objectForKey_(e.file); if (t) return t; const full = cls("UIImage").imageWithContentsOfFile_(pathOf(e)); if (!full) return null; const [w, h] = full.size(), k = w > 0 && h > 0 ? Math.min(1, 52 / Math.max(w, h)) : 1;
  t = full.imageByPreparingThumbnailOfSize_([w * k, h * k]); if (t) thumbs.setObject_forKey_(t, e.file); return t;
}
// The two buttons under a row: the row that was swiped last is the one they are about.
let swiped = null; const act = fn => callback(() => { const at = swiped; swiped = null; if (at && entries(at[0])[at[1]] === at[2]) { fn(at); save(); } table.reloadData(); });
const remove = act(([section, row, e]) => { entries(section).splice(row, 1); drop(e); }), star = act(([section, row, e]) => { entries(section).splice(row, 1); entries(section ? 0 : 1).unshift(e); });

const Panel = newClass("JinsbClipLogPanel", "UIView", {
  "cl_close:": ["v24@0:8@16", () => close()], "cl_keyboard:": ["v24@0:8@16", () => { if (!open) safe("panel", show); }], "cl_swiped:": ["v24@0:8@16", () => safe("panel", show)],
  "numberOfSectionsInTableView:": ["q24@0:8@16", () => 2], "tableView:numberOfRowsInSection:": ["q32@0:8@16q24", (self, orig, t, section) => entries(section).length],
  "tableView:titleForHeaderInSection:": ["@32@0:8@16q24", (self, orig, t, section) => section ? (recent.length ? "Recent" : "Nothing copied yet") : kept.length ? "★ Favourites" : null],
  "tableView:cellForRowAtIndexPath:": ["@32@0:8@16@24", (self, orig, t, at) => {
    const e = entries(at.section())[at.row()] || { text: "" }, kind = e.file ? "image" : "text", c = t.dequeueReusableCellWithIdentifier_(kind) || cls("UITableViewCell").alloc().initWithStyle_reuseIdentifier_(3, kind), line = c.textLabel(), sub = c.detailTextLabel();
    c.setBackgroundColor_(color("clearColor")); line.setNumberOfLines_(2); line.setFont_(cls("UIFont").systemFontOfSize_(15)); sub.setTextColor_(color("secondaryLabelColor")); const when = cls("NSDateFormatter").localizedStringFromDate_dateStyle_timeStyle_(e.date || new Date(), 1, 1);
    if (e.file) { c.imageView().setImage_(safe("picture", () => thumb(e)) || null); line.setText_("Image"); sub.setText_(cls("NSByteCountFormatter").stringFromByteCount_countStyle_(Number(e.size) || 0, 0) + ", " + when); } else { line.setText_(String(e.text).slice(0, 300)); sub.setText_(when); } return c;
  }],
  "tableView:didSelectRowAtIndexPath:": ["v32@0:8@16@24", (self, orig, t, at) => { const e = entries(at.section())[at.row()]; if (!e) return; t.deselectRowAtIndexPath_animated_(at, true); safe("pick", () => pick(e)); close(); if (pref("paste")) after(0.15, paste); }],
  "tableView:trailingSwipeActionsConfigurationForRowAtIndexPath:": ["@32@0:8@16@24", (self, orig, t, at) => {
    const section = at.section(), e = entries(section)[at.row()], A = cls("UIContextualAction"); if (!e) return null; swiped = [section, at.row(), e];
    return cls("UISwipeActionsConfiguration").configurationWithActions_([A.contextualActionWithStyle_title_handler_(1, "Delete", remove), A.contextualActionWithStyle_title_handler_(0, section ? "★" : "☆", star)]);
  }],
  "gestureRecognizerShouldBegin:": ["B24@0:8@16", (self, orig, g) => safe("swipe", () => {
    const info = swipeInfo(g); if (!info) return info === null;
    const point = g.locationInView_(info.view);
    if (swipeMode !== "On the keyboard") return edgePoint(info, point);
    const p = info.view.convertPoint_toCoordinateSpace_(point, info.screen.fixedCoordinateSpace());
    return !!app().systemUIScenesCoordinator().inputUISceneController().pointInScreenFixedCoordinateSpace_isInsideKeyboardContentOnDisplay_(p, info.screen.displayIdentity());
  }) === true],
  "gestureRecognizer:shouldReceiveTouch:": ["B32@0:8@16@24", (self, orig, g, touch) => safe("touch", () => {
    const info = swipeInfo(g); if (!info) return info === null;
    const point = touch.locationInView_(info.view);
    if (swipeMode !== "On the keyboard") return edgePoint(info, point);
    const p = info.view.convertPoint_toCoordinateSpace_(point, info.screen.fixedCoordinateSpace());
    return !!app().systemUIScenesCoordinator().inputUISceneController().pointInScreenFixedCoordinateSpace_isInsideKeyboardContentOnDisplay_(p, info.screen.displayIdentity());
  }) === true],
});

// Both keyboard and edge swipes use the system gesture window, above the foreground app and its keyboard.
let swipes = null, swipeMode = null;
function swipeInfo(g) {
  let i = swipes ? swipes.indexOf(g) : -1;
  if (i < 0) {
    const name = /^cl(\d+)$/.exec(g.name() || ""); if (!name) return null;
    i = Number(name[1]);
  }
  if (open || !swipeMode) return false;
  const o = orientation(); if (i % 4 !== [0, 0, 1, 3, 2][o]) return false;
  const screen = cls("UIScreen").screens()[i >> 2] || cls("UIScreen").mainScreen();
  return { screen, view: g.view(), o };
}
function edgePoint(info, point) {
  const space = info.screen.fixedCoordinateSpace(), [ox, oy, W, H] = space.bounds(), p = info.view.convertPoint_toCoordinateSpace_(point, space);
  const x = p[0] - ox, y = p[1] - oy, o = info.o;
  const [vx, vy, w, h] = o === 2 ? [W - x, H - y, W, H] : o === 3 ? [y, W - x, H, W] : o === 4 ? [H - y, x, H, W] : [x, y, W, H];
  const distance = swipeMode === "At the left edge" ? vx : w - vx;
  return distance >= 0 && distance <= 48 && vy >= 20 && vy <= h;
}
function arrange(on) {
  const how = on ? String(pref("open")) : "Off";
  swipeMode = ["On the keyboard", "At the right edge", "At the left edge"].includes(how) ? how : null;
  if (!swipeMode) { for (const g of swipes || []) g.setEnabled_(false); return; }
  if (!ready()) { log("no panel yet"); return; }
  if (!swipes) {
    swipes = []; const manager = cls("_UISystemGestureManager").sharedInstance(), screens = cls("UIScreen").screens();
    screens.forEach((s, n) => [4, 8, 2, 1].forEach((direction, k) => {
      const g = cls("UISwipeGestureRecognizer").alloc().initWithTarget_action_(panel, "cl_keyboard:"); g.setDirection_(direction); g.setName_("cl" + (n * 4 + k)); g.setDelegate_(panel); g.setDelaysTouchesEnded_(false);
      manager.addGestureRecognizer_toDisplayWithIdentity_(g, s.displayIdentity()); swipes.push(g);
    }));
  }
  const keyboard = swipeMode === "On the keyboard";
  for (const g of swipes) {
    g.setEnabled_(false);
    g.setValue_forKey_(keyboard ? 110 : 65, "minimumPrimaryMovement");
    g.setValue_forKey_(keyboard ? 90 : 38, "maximumSecondaryMovement");
    g.setValue_forKey_(0.8, "maximumDuration");
    g.setEnabled_(true);
  }
}
function observe() {
  onPost("com.apple.pasteboard.notify.changed", copied);
  onPost("com.34306.cliplog.toggle", () => safe("panel", show));
}
observe();
after(2, () => { if (seen < 0) safe("pasteboard", () => { seen = board().changeCount(); }); safe("swipe", () => arrange(true)); }); onPrefs(() => safe("swipe", () => arrange(true)));
// An update of jinsb moves its folder, with what is in it; the new address comes when jinsb is opened. What was copied in between is saved then.
onPrefs(() => { const now = home(); if (now === folder) return; folder = now; files.createDirectoryAtPath_withIntermediateDirectories_attributes_error_(folder, true, null, null); save(); });
onSwitch(on => {
  if (!on) {
    open = false; turn++; asked = 0;
    safe("swipe", () => arrange(false));
    safe("hide panel", () => { if (window) window.setHidden_(true); });
    if (lookupTimer) { lookupTimer(); lookupTimer = null; }
    safe("cancel read", cancelRead);
    safe("cancel write", cancelWrite);
    safe("pause history", pauseHistory);
    safe("clear thumbnails", () => thumbs.removeAllObjects());
    for (const usage of [...pressed].reverse()) safe("release key", () => key(usage, 0));
  } else {
    observe();
    if (historySnapshot) save();
    safe("pasteboard", () => { seen = board().changeCount(); });
    safe("swipe", () => arrange(true));
  }
});
