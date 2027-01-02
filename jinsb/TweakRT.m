// TweakRT.m - what tweak code compiled into this app needs at run time (see RLTweak.h and tools/tweak_asm.py):
//   * class references of the tweak are pointed at SpringBoard's classes (class proxies),
//   * the tweak's constructors (%ctor) run once the bridge is ready, on the main thread,
//   * the Objective-C runtime functions a tweak calls directly work on SpringBoard's classes and objects,
//   * property-list / data files the sandbox hides from this app are read by SpringBoard instead.
#include <stdatomic.h>
#import <UIKit/UIKit.h>
#import "Bridge.h"
#include <sys/sysctl.h>
#import "Inject.h"
#import "Resident.h"
#import "Script.h"
#include <objc/runtime.h>
#include <pthread.h>
#include <ptrauth.h>
#include <mach-o/getsect.h>
#include <mach-o/ldsyms.h>

static uint64_t c_retained(const char *fn, uint64_t a0, uint64_t a1) { uint8_t f[RL_FRAME] = {0}, r[RL_FRAME] = {0}; RL_X(f, 0) = a0; RL_X(f, 1) = a1; return rl_raw(rl_fn(fn), f, RL_FRAME, r, 1) ? 0 : RL_X(r, 0); }      // object result, retained with the call
static const char *intern(NSString *s) { return s ? sel_getName(sel_registerName(s.UTF8String)) : NULL; }      // a C string that stays

// ---------------- start ----------------
static void swizzle_file_readers(void);
// ---------------- the tweaks' "main thread" ----------------
// Tweak code (constructors, hooks, its main-queue blocks and timers) runs on one serial queue of its own, which is
// what dispatch_get_main_queue() means inside a tweak (RLTweak.h). It must not be this app's real main thread: a
// tweak block waits for SpringBoard's main thread with every call, SpringBoard's main thread can be busy for many
// seconds (a home screen layout with hundreds of hooked calls), and an app whose main thread does not answer a
// scene update within 10 s is killed by the system (2026-11-20 15:45, "scene-update watchdog") - with every hook.
static char g_tweak_key;
dispatch_queue_t rl_tweak_queue(void) {
    static dispatch_queue_t q; static dispatch_once_t once;
    dispatch_once(&once, ^{ q = dispatch_queue_create("rl.tweak", dispatch_queue_attr_make_with_qos_class(DISPATCH_QUEUE_SERIAL, QOS_CLASS_USER_INITIATED, 0)); dispatch_queue_set_specific(q, &g_tweak_key, &g_tweak_key, NULL); });
    return q;
}
id rl_object_for_pointer(const void *remote) { return remote ? rl_import((uint64_t)remote, 1, 0) : nil; }
int rl_on_tweak_thread(void) { return dispatch_get_specific(&g_tweak_key) != NULL; }
void rl_when_app_gone(id target, SEL sel, NSUInteger arg) {
    RLProxy *p = rl_as_proxy(target); uint64_t r = p ? p.remote : 0; if (!r || !sel) return;
    static NSMutableSet *seen; static dispatch_once_t once; dispatch_once(&once, ^{ seen = [NSMutableSet set]; });
    NSString *key = [NSString stringWithFormat:@"%llx %s", r, sel_getName(sel)]; @synchronized (seen) { if ([seen containsObject:key]) return; [seen addObject:key]; }
    rl_deadman_message(r, sel_getName(sel), arg);
    if (sel == @selector(setHidden:)) rl_deadman_note_state(r, "setHidden:", rl_m(r, "isHidden", 0));
    else if (sel == @selector(setEnabled:)) rl_deadman_note_state(r, "setEnabled:", rl_m(r, "isEnabled", 0));
}

// Which tweaks run. Every constructor in __DATA,__rl_ctors carries the name of its tweak (tools/tweak_asm.py). The
// launch argument "tweaks=a,b" names them for one run; else the switches of the app's "Tweaks" tab count. Without a
// switch only the tweaks named here are on: the others are made for one device (DuoMirror, Dock5) or change more
// than they add (Atria, Cylinder), so the user turns them on.
typedef struct { const char *name; void *fn; } tw_ctor;
static NSString *const kTweaksOnByDefault = @" 2nd NetHUD MilkyWay ";
// Tweaks made for one kind of device. "duo": the two-display iPhone (iPhone19,4); "bar": every other device.
static NSString *const kTweaksForDuo = @" DuoMirror Dock5 ", *const kTweaksForBar = @" ";
int rl_device_is_duo(void) {
    static int duo = -1; if (duo < 0) { char m[32] = {0}; size_t n = sizeof m - 1; sysctlbyname("hw.machine", m, &n, NULL, 0); duo = !strcmp(m, "iPhone19,4"); }
    return duo;
}
// `only`: nil or "", "duo", "bar" (a package's field of that name, Sources.h)
BOOL rl_device_fits(NSString *only) { return !only.length || ([only isEqualToString:@"duo"] ? rl_device_is_duo() : [only isEqualToString:@"bar"] ? !rl_device_is_duo() : YES); }
BOOL rl_tweak_fits(NSString *name) {
    NSString *key = [NSString stringWithFormat:@" %@ ", name];
    return [kTweaksForDuo containsString:key] ? rl_device_is_duo() : [kTweaksForBar containsString:key] ? !rl_device_is_duo() : YES;
}
NSArray<NSString *> *rl_tweak_names(void) {
    unsigned long size = 0; tw_ctor *c = (tw_ctor *)getsectiondata(&_mh_execute_header, "__DATA", "__rl_ctors", &size); NSMutableArray *a = [NSMutableArray array];
    for (unsigned long i = 0; c && i < size / sizeof(tw_ctor); i++) if (c[i].name && ![a containsObject:@(c[i].name)]) [a addObject:@(c[i].name)];
    return [a sortedArrayUsingSelector:@selector(caseInsensitiveCompare:)];
}
BOOL rl_tweak_on(NSString *name) {
    if ([name isEqualToString:@"selftest"]) return YES;
    if (!rl_tweak_fits(name)) return NO;
    for (NSString *arg in NSProcessInfo.processInfo.arguments) if ([arg hasPrefix:@"tweaks="]) return [[[arg substringFromIndex:7] componentsSeparatedByString:@","] containsObject:name];
    id set = [NSUserDefaults.standardUserDefaults objectForKey:[@"tweak." stringByAppendingString:name]];
    return set ? [set boolValue] : [kTweaksOnByDefault containsString:[NSString stringWithFormat:@" %@ ", name]];
}
void rl_tweak_set(NSString *name, BOOL on) { [NSUserDefaults.standardUserDefaults setBool:on forKey:[@"tweak." stringByAppendingString:name]]; }

// Some of the tweaks in this app are also there as a script, which lives in SpringBoard and goes on without this app
// (Resident.m). Where it starts, the compiled one does not; where it does not, the compiled one runs as ever.
static NSMutableSet<NSString *> *gCompiled;         // the names whose constructors have run
static BOOL stays(NSString *name) {
    NSString *script = rl_resident_builtin(name);
    if (!script) return NO;
    if (rl_resident_start(name, script)) return YES;
    // Do not install a compiled fallback over an earlier copy that could not be removed.
    return !rl_resident_stop(name);
}
#ifndef RL_APP_ENGINE
typedef BOOL (^NativeLifecycle)(BOOL);
static NSMutableDictionary<NSString *, NativeLifecycle> *gNativeLifecycle;
static NSMutableSet<NSString *> *gNativePaused;

void rl_native_lifecycle(const char *name, NativeLifecycle handler) {
    if (!name || !handler) return;
    if (!gNativeLifecycle) {
        gNativeLifecycle = [NSMutableDictionary dictionary];
        gNativePaused = [NSMutableSet set];
    }
    gNativeLifecycle[@(name)] = [handler copy];
}
static BOOL native_set_active(NSString *name, BOOL on) {
    NativeLifecycle handler = gNativeLifecycle[name];
    if (!handler) return NO;
    if (on != [gNativePaused containsObject:name]) return YES;
    void *owner = (__bridge void *)[gCompiled member:name];
    // Stop routing new callbacks to a native tweak before its teardown handler
    // touches UIKit or cancels its timers. Resume only after the handler has
    // completed, so a partially resumed tweak cannot receive a callback early.
    if (!on) rl_hooks_set_owner_active(owner, NO);
    @try {
        if (handler(on)) {
            if (on) {
                [gNativePaused removeObject:name];
                rl_hooks_set_owner_active(owner, YES);
            } else [gNativePaused addObject:name];
            return YES;
        }
    } @catch (id e) { rl_log(@"[TWEAK] %@ lifecycle: %@", name, e); }
    // Keep a failed transition paused. This is fail-closed for teardown and
    // lets a later Start retry the resume handler instead of silently
    // treating a partially resumed tweak as active.
    [gNativePaused addObject:name];
    rl_hooks_set_owner_active(owner, NO);
    rl_log(@"[TWEAK] %@ could not %@", name, on ? @"resume" : @"stop");
    return NO;
}
static BOOL builtin_can_resume_on_queue(void) {
    for (NSString *name in gCompiled) if (!gNativeLifecycle[name]) return NO;
    for (NSString *name in rl_tweak_names()) {
        if ([name isEqualToString:@"selftest"] && !g_inj_local) continue;
        if (rl_tweak_on(name) && ![gCompiled containsObject:name] && !rl_resident_builtin(name)) return NO;
    }
    return YES;
}
BOOL rl_builtin_tweaks_can_resume(void) {
    __block BOOL ok;
    void (^check)(void) = ^{ ok = builtin_can_resume_on_queue(); };
    if (rl_on_tweak_thread()) check(); else dispatch_sync(rl_tweak_queue(), check);
    return ok;
}
BOOL rl_pause_builtin_tweaks(void) {
    __block BOOL ok = YES;
    void (^pause)(void) = ^{
        for (NSString *name in gCompiled)
            if (gNativeLifecycle[name] && !native_set_active(name, NO)) ok = NO;
    };
    if (rl_on_tweak_thread()) pause(); else dispatch_sync(rl_tweak_queue(), pause);
    return ok;
}
BOOL rl_resume_builtin_tweaks(void) {
    __block BOOL ok = YES;
    void (^resume)(void) = ^{
        if (!builtin_can_resume_on_queue()) { ok = NO; return; }
        for (NSString *name in rl_tweak_names()) {
            if ([name isEqualToString:@"selftest"] && !g_inj_local) continue;
            if ([gCompiled containsObject:name]) {
                if (!native_set_active(name, rl_tweak_on(name))) { ok = NO; break; }
            } else if (rl_tweak_on(name) && !stays(name)) { ok = NO; break; }
        }
    };
    if (rl_on_tweak_thread()) resume(); else dispatch_sync(rl_tweak_queue(), resume);
    return ok;
}
#endif
void rl_tweak_switched(NSString *name, BOOL on) {
    if (!g_rl_ready || script_runtime_stopped() || !gCompiled || !rl_tweak_fits(name)) return;
    if ([gCompiled containsObject:name]) {
#ifndef RL_APP_ENGINE
        if (gNativeLifecycle[name]) native_set_active(name, on);
#endif
        return;
    }
    if (!on) rl_resident_set_active(name, NO); else if (!stays(name)) rl_log(@"[TWEAK] %@ starts with the next Inject", name);
}

void rl_tweaks_start(void) {
    static int done; if (done) return; done = 1;
    unsigned long size = 0; void **refs = (void **)getsectiondata(&_mh_execute_header, "__DATA", "__rl_clsrefs", &size); int n = 0, remote = 0;
    for (unsigned long i = 0; refs && i < size / 8; i++) { if (!refs[i]) continue; Class c = (__bridge Class)refs[i]; n++; const char *name = class_getName(c);
        if (rl_is_tweak_class(c) || rl_is_local_class_name(name)) continue;
        refs[i] = (__bridge void *)[RLProxy proxyForClassNamed:@(name)]; remote++; }
    tw_ctor *ctors = (tw_ctor *)getsectiondata(&_mh_execute_header, "__DATA", "__rl_ctors", &size); int nc = ctors ? (int)(size / sizeof(tw_ctor)) : 0;
    rl_log(@"[TWEAK] %d class references (%d now mean SpringBoard's classes), %d constructors", n, remote, nc);
    for (NSString *name in rl_tweak_names()) if (!rl_tweak_fits(name)) rl_log(@"[TWEAK] %@ is not for this device", name); else if (!rl_tweak_on(name)) rl_log(@"[TWEAK] %@ is switched off (button \"Tweaks\", or the launch argument tweaks=name,name)", name);
    if (!g_inj_local) swizzle_file_readers();
    void (^run)(void) = ^{ gCompiled = [NSMutableSet set]; NSMutableSet *there = [NSMutableSet set];
        for (NSString *name in rl_tweak_names()) if (rl_tweak_on(name) && stays(name)) [there addObject:name];
        for (int i = 0; i < nc; i++) { if (!ctors[i].fn || !ctors[i].name || !rl_tweak_on(@(ctors[i].name)) || [there containsObject:@(ctors[i].name)]) continue;
        if (!g_inj_local && !strcmp(ctors[i].name, "selftest")) continue;
        NSString *name = @(ctors[i].name); [gCompiled addObject:name];
        void *previous = rl_hook_owner_scope((__bridge void *)[gCompiled member:name]);
        void (*fn)(int, char **, char **) = ptrauth_sign_unauthenticated(ptrauth_strip(ctors[i].fn, ptrauth_key_function_pointer), ptrauth_key_function_pointer, 0);
        @try { fn(0, NULL, NULL); } @catch (id e) { rl_log(@"[TWEAK] exception in a constructor of %s: %@", ctors[i].name, e); } @finally { rl_hook_owner_scope(previous); } } };
    if ([NSProcessInfo.processInfo.arguments containsObject:@"notweaks"]) { rl_log(@"[TWEAK] launch argument \"notweaks\": constructors not run"); return; }
    if (rl_on_tweak_thread()) run(); else dispatch_sync(rl_tweak_queue(), run);
}

// ---------------- the tweak's dispatch blocks (RLTweak.h) ----------------
#ifndef RL_APP_ENGINE
static _Atomic BOOL gNativeDetached;
static NSHashTable *gNativeTimers;
void rl_stop_native_work(void) {
    gNativeDetached = YES;
    void (^stop)(void) = ^{
        for (dispatch_source_t source in gNativeTimers.allObjects) {
            extern void jinsb_resting_cancel(dispatch_source_t source);
            jinsb_resting_cancel(source);
            dispatch_source_cancel(source);
        }
        [gNativeTimers removeAllObjects];
    };
    if (rl_on_tweak_thread()) stop(); else dispatch_sync(rl_tweak_queue(), stop);
}
#endif
dispatch_block_t rl_guard(dispatch_block_t block) {
    if (!block) return block;
    return ^{
#ifndef RL_APP_ENGINE
        if (gNativeDetached) return;
#endif
        @try { @autoreleasepool { block(); } } @catch (id e) {
        static _Atomic int n; int k = ++n;
        if (k <= 20 || k % 100 == 0) rl_log(@"[TWEAK] exception in a block of the tweak (number %d, the block was left): %@", k, e); } };
}

// ---------------- timers and the display ----------------
// A display wake resumes each deferred timer once, in staggered groups, and lets the normal timer resume afterwards.
#ifndef RL_APP_ENGINE
#include <notify.h>
static _Atomic int g_display_off;
static NSMutableDictionary<NSNumber *, dispatch_block_t> *g_resting;
static NSUInteger g_displayGeneration;
static uint64_t g_wakeUntil;
static void run_resting(NSNumber *key, dispatch_block_t block, NSUInteger generation, NSUInteger index) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(150 + MIN(index * 30, 900)) * NSEC_PER_MSEC), rl_tweak_queue(), ^{
        @synchronized (g_resting) {
            if (g_display_off || generation != g_displayGeneration || g_resting[key] != block) return;
            [g_resting removeObjectForKey:key];
        }
        block();
    });
}
static void display_watch(void) {
    static dispatch_once_t once; dispatch_once(&once, ^{
        g_resting = [NSMutableDictionary dictionary]; static int token;
        static int seen_on;
        void (^look)(int) = ^(int t) {
            uint64_t on = 1; if (notify_get_state(t, &on) != NOTIFY_STATUS_OK) on = 1;
            @synchronized (g_resting) {
                if (on) seen_on = 1;
                BOOL off = !on && seen_on;
                if (off == g_display_off) return;
                g_display_off = off; g_displayGeneration++;
                if (off) return;
                g_wakeUntil = clock_gettime_nsec_np(CLOCK_UPTIME_RAW) + 250 * NSEC_PER_MSEC;
                NSUInteger index = 0;
                for (NSNumber *key in g_resting) run_resting(key, g_resting[key], g_displayGeneration, index++);
                rl_log(@"[TWEAK] display awake; %lu deferred timer(s)", (unsigned long)g_resting.count);
            }
        };
        if (notify_register_dispatch("com.apple.iokit.hid.displayStatus", &token, dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), look) == NOTIFY_STATUS_OK) look(token);
    });
}
dispatch_block_t jinsb_resting(dispatch_source_t source, dispatch_block_t block) {
    display_watch(); NSNumber *key = @((uint64_t)(__bridge const void *)source); __weak dispatch_source_t weak = source;
    dispatch_block_t late = ^{ dispatch_source_t s = weak; if (s && !dispatch_source_testcancel(s)) @autoreleasepool { block(); } };
    return ^{
        @synchronized (g_resting) {
            if (g_resting[key]) return;
            if (g_display_off) { g_resting[key] = late; return; }
            if (clock_gettime_nsec_np(CLOCK_UPTIME_RAW) < g_wakeUntil) {
                g_resting[key] = late; run_resting(key, late, g_displayGeneration, g_resting.count - 1); return;
            }
        }
        @autoreleasepool { block(); }
    };
}
void jinsb_resting_cancel(dispatch_source_t source) {
    if (!source || !g_resting) return;
    NSNumber *k = @((uint64_t)(__bridge const void *)source);
    @synchronized (g_resting) { [g_resting removeObjectForKey:k]; }
}
void jinsb_timer_handler(dispatch_source_t source, dispatch_block_t block) {
    if (!gNativeTimers) gNativeTimers = [NSHashTable weakObjectsHashTable];
    if (gNativeDetached) { dispatch_source_cancel(source); return; }
    if (block) [gNativeTimers addObject:source];
    else [gNativeTimers removeObject:source];
    dispatch_source_set_event_handler(source, block ? jinsb_resting(source, block) : nil);
}
#endif

// ---------------- classes ----------------
Class rl_NSClassFromString(NSString *name) { return name ? rl_getClass(name.UTF8String) : Nil; }
static NSString *class_name(Class c) { RLProxy *p = rl_as_proxy((id)c); if (!p) return c ? @(class_getName(c)) : nil; if (p.className) return p.className; uint64_t r = p.remote; return r ? rl_string(rl_c("class_getName", 1, r)) : nil; }
NSString *rl_NSStringFromClass(Class c) { return class_name(c); }
const char *rl_class_getName(Class c) { return intern(class_name(c)) ?: "nil"; }
static _Thread_local void *tl_last;         // the proxy whose class was asked for last: the object an Ivar is about to be used on
Class rl_object_getClass(id o) {
    RLProxy *p = rl_as_proxy(o); if (!p) return object_getClass(o); tl_last = (__bridge void *)p;
    if (rl_is_tweak_class(object_getClass(o))) return object_getClass(o);        // an object of a tweak class
    uint64_t r = p.remote; Class c = r ? rl_local_class(rl_c("object_getClass", 1, r)) : Nil;
    // A pump call inside rl_local_class() may have run a hook on this thread, which can call object_getClass() on
    // some other object and change tl_last.  Restore it: the caller is about to use the ivar of THIS object.
    tl_last = (__bridge void *)p;
    return c;
}
const char *rl_object_getClassName(id o) { return o ? rl_class_getName(rl_object_getClass(o)) : "nil"; }
Class rl_class_getSuperclass(Class c) {
    RLProxy *p = rl_as_proxy((id)c); uint64_t rc = p ? p.remote : c && class_getSuperclass(c) == RLProxy.class ? rl_twin_remote(c) : 0;
    return rc ? rl_local_class(rl_c("class_getSuperclass", 1, rc)) : c ? class_getSuperclass(c) : Nil;
}
BOOL rl_class_respondsToSelector(Class c, SEL sel) {
    if (!c || !sel) return NO; RLProxy *p = rl_as_proxy((id)c); if (!p && class_respondsToSelector(c, sel)) return YES;
    uint64_t rc = p ? p.remote : rl_is_tweak_class(c) ? rl_twin_remote(c) : 0; return rc && (rl_c("class_respondsToSelector", 2, rc, rl_sel(sel_getName(sel))) & 1);
}
// %new: the class gets a method whose implementation is the tweak's function. Like the real function it does not
// replace a method the class itself already has.
BOOL rl_class_addMethod(Class c, SEL name, IMP imp, const char *types) {
    RLProxy *p = rl_as_proxy((id)c); if (!p) return class_addMethod(c, name, imp, types);
    uint64_t rc = p.remote, rsel = rl_sel(sel_getName(name)); if (!rc || !types) return NO;
    uint64_t sup = rl_c("class_getSuperclass", 1, rc), m = rl_c("class_getInstanceMethod", 2, rc, rsel), sm = sup ? rl_c("class_getInstanceMethod", 2, sup, rsel) : 0;
    if (m && m != sm) { uint64_t t; rl_scratch(64, &t); if (rl_c("dladdr", 2, rl_c("method_getImplementation", 1, m) & 0x7fffffffffull, t)) return NO; }      // its own method - unless it is no code of any image: left by an earlier run of this app
    return rl_method_add(rc, class_name(c).UTF8String, name, imp, types, sup) == 0;
}

// ---------------- instance variables ----------------
// Tweaks read ivars as *(id *)((char *)object + ivar_getOffset(ivar)). For an object of SpringBoard the Ivar is a
// token of ours and ivar_getOffset() fetches the value into a cell of the token and returns the distance from the
// object (the proxy asked about last) to that cell - so that read gets the real value. Writes are not sent back.
typedef struct { uint64_t magic, riv, roff; char name[128], type[1024]; void *cell; int isobj; } rl_ivar;
#define IV_MAGIC 0x524c497661724c52ull
static NSMutableDictionary *g_toks;
static rl_ivar *tok_of(Ivar v) { if (!v) return NULL; __block rl_ivar *t = NULL; @synchronized (g_toks) { if (g_toks[@((uint64_t)(void *)v)]) t = (rl_ivar *)(void *)v; } return t && t->magic == IV_MAGIC ? t : NULL; }
static Ivar tok_for(uint64_t riv) {
    static dispatch_once_t once; dispatch_once(&once, ^{ g_toks = [NSMutableDictionary dictionary]; }); if (!riv) return NULL;
    @synchronized (g_toks) { for (NSNumber *k in g_toks) { rl_ivar *t = (rl_ivar *)(void *)k.unsignedLongLongValue; if (t->riv == riv) return (Ivar)(void *)t; } }
    rl_ivar *t = calloc(1, sizeof *t); t->magic = IV_MAGIC; t->riv = riv; t->roff = rl_c("ivar_getOffset", 1, riv);
    strlcpy(t->name, rl_string(rl_c("ivar_getName", 1, riv)).UTF8String ?: "", sizeof t->name); strlcpy(t->type, rl_string(rl_c("ivar_getTypeEncoding", 1, riv)).UTF8String ?: "", sizeof t->type); t->isobj = t->type[0] == '@';
    @synchronized (g_toks) { g_toks[@((uint64_t)(void *)t)] = @YES; } return (Ivar)(void *)t;
}
Ivar rl_class_getInstanceVariable(Class c, const char *name) {
    RLProxy *p = rl_as_proxy((id)c); if (!p) return c && name ? class_getInstanceVariable(c, name) : NULL;
    // Whatever pumps inside here may run hooks that call object_getClass() on another object; keep tl_last pointing
    // at the object whose ivar the caller is resolving.
    void *saved = tl_last;
    uint64_t rc = p.remote; if (!rc || !name) { tl_last = saved; return NULL; }
    static NSMutableDictionary *seen; static dispatch_once_t once; dispatch_once(&once, ^{ seen = [NSMutableDictionary dictionary]; }); NSString *key = [NSString stringWithFormat:@"%llx %s", rc, name]; NSNumber *have;
    @synchronized (seen) { have = seen[key]; } if (have) { tl_last = saved; return (Ivar)(void *)have.unsignedLongLongValue; }             // asked before (also: "has no such ivar")
    Ivar v = tok_for(rl_c("class_getInstanceVariable", 2, rc, rl_cstr(name))); @synchronized (seen) { seen[key] = @((uint64_t)(void *)v); } tl_last = saved; return v;
}
Ivar *rl_class_copyIvarList(Class c, unsigned int *count) {
    RLProxy *p = rl_as_proxy((id)c); if (!p) return class_copyIvarList(c, count);
    uint64_t rc = p.remote, t; uint32_t *cnt = rl_scratch(8, &t); uint64_t list = rc ? rl_c("class_copyIvarList", 2, rc, t) : 0; unsigned n = list ? *cnt : 0; if (count) *count = n; if (!n) { if (list) rl_c("free", 1, list); return NULL; }
    uint64_t t2; uint64_t *l = rl_scratch(8 * n, &t2); rl_c("memcpy", 3, t2, list, (uint64_t)8 * n); uint64_t *rivs = malloc(8 * n); memcpy(rivs, l, 8 * n); rl_c("free", 1, list);
    Ivar *out = calloc(n + 1, sizeof(Ivar)); for (unsigned i = 0; i < n; i++) out[i] = tok_for(rivs[i]); free(rivs); return out;
}
const char *rl_ivar_getName(Ivar v) { rl_ivar *t = tok_of(v); return t ? t->name : v ? ivar_getName(v) : NULL; }
const char *rl_ivar_getTypeEncoding(Ivar v) { rl_ivar *t = tok_of(v); return t ? t->type : v ? ivar_getTypeEncoding(v) : NULL; }
id rl_object_getIvar(id o, Ivar v) {
    rl_ivar *t = tok_of(v); RLProxy *p = rl_as_proxy(o); if (!t || !p) return t ? nil : object_getIvar(o, v);
    uint64_t r = p.remote;
    return (t->isobj && r) ? rl_import(c_retained("object_getIvar", r, t->riv), 0, 1) : nil;
}
ptrdiff_t rl_ivar_getOffset(Ivar v) {
    rl_ivar *t = tok_of(v); if (!t) return v ? ivar_getOffset(v) : 0;
    RLProxy *p = rl_as_proxy((__bridge id)tl_last); uint64_t r = p ? p.remote : 0; void *old = t->isobj ? t->cell : NULL; t->cell = NULL;
    if (r && t->isobj) { id o = rl_import(c_retained("object_getIvar", r, t->riv), 0, 1); t->cell = o ? (void *)CFBridgingRetain(o) : NULL; }
    else if (r) { uint64_t tt; uint64_t *l = rl_scratch(8, &tt); rl_c("memcpy", 3, tt, r + t->roff, 8ull); t->cell = (void *)*l; }
    if (old) CFAutorelease(old);            // the previous value may still be in use by the caller
    return p ? (char *)&t->cell - (char *)(__bridge void *)p : 0;
}

// MSHookIvar<T> (substrate.h): the bytes of an ivar. A tweak object's own ivars are here; everything else of a proxy
// is in SpringBoard and goes through memory both sides see. 0 = done.
int rl_ivar_bytes(id o, const char *name, void *buf, size_t size, int write) {
    if (!o || !name || !buf || !size) return -1;
    Ivar lv = class_getInstanceVariable(object_getClass(o), name); RLProxy *p = rl_as_proxy(o);
    if (lv && (!p || rl_is_tweak_class(object_getClass(o)))) { void *at = (uint8_t *)(__bridge void *)o + ivar_getOffset(lv); if (write) memcpy(at, buf, size); else memcpy(buf, at, size); return 0; }
    uint64_t r = p ? p.remote : 0; if (!r || size > 1024) return -1;
    uint64_t rc = rl_c("object_getClass", 1, r), riv = rc ? rl_c("class_getInstanceVariable", 2, rc, rl_cstr(name)) : 0;
    if (!riv) { rl_log(@"[TWEAK] MSHookIvar: %@ has no ivar %s", class_name(rl_local_class(rc)), name); return -1; }
    uint64_t off = rl_c("ivar_getOffset", 1, riv), isize = rl_c("class_getInstanceSize", 1, rc), t; void *l = rl_scratch(size, &t);
    if (off < 8 || off + size > isize) { rl_log(@"[TWEAK] MSHookIvar: %s (%zu bytes at %llu) does not fit the object (%llu bytes) - left alone", name, size, off, isize); return -1; }
    if (write) { memcpy(l, buf, size); rl_c("memcpy", 3, r + off, t, (uint64_t)size); } else { rl_c("memcpy", 3, t, r + off, (uint64_t)size); memcpy(buf, l, size); }
    return 0;
}

int rl_setIvarObject(id o, const char *name, id value) {
    RLProxy *p = rl_as_proxy(o); if (!p || !p.remote || !name) return -1;
    uint64_t r = p.remote;
    uint64_t rc = rl_c("object_getClass", 1, r);
    uint64_t riv = rc ? rl_c("class_getInstanceVariable", 2, rc, rl_cstr(name)) : 0;
    if (!riv) return -2;
    uint64_t v = 0; RLProxy *vp = rl_as_proxy(value); if (vp) v = vp.remote;
    if (v) rl_c("objc_retain", 1, v);
    rl_c("object_setIvar", 3, r, riv, v);
    return 0;
}

// ---------------- %subclass ----------------
// A subclass of a SpringBoard class is made inside SpringBoard and registered at once (methods can still be added;
// it gets no ivars). One of that name that an earlier run of this app left there is used again.
Class rl_objc_allocateClassPair(Class sup, const char *name, size_t extra) {
    if (!sup) return Nil;                   // the class to build on is missing in SpringBoard (the real function would make a root class)
    RLProxy *p = rl_as_proxy((id)sup); if (!p) return objc_allocateClassPair(sup, name, extra);
    uint64_t rs = p.remote; if (!rs || !name) return Nil;
    if (!rl_c("objc_getClass", 1, rl_cstr(name))) { uint64_t rc = rl_c("objc_allocateClassPair", 3, rs, rl_cstr(name), 0ull); if (!rc) return Nil; rl_c("objc_registerClassPair", 1, rc); }
    return rl_getClass(name);
}
void rl_objc_registerClassPair(Class c) { if (c && !rl_as_proxy((id)c)) objc_registerClassPair(c); }

// ---------------- methods of SpringBoard's classes, looked at by a tweak ----------------
typedef struct { uint64_t magic; char types[1000]; } rl_meth;
#define ME_MAGIC 0x524c4d6574684c52ull
static NSMutableDictionary *g_meths;
static rl_meth *meth_of(Method m) { if (!m) return NULL; __block int known = 0; @synchronized (RLProxy.class) { known = g_meths[@((uint64_t)(void *)m)] != nil; } return known && ((rl_meth *)(void *)m)->magic == ME_MAGIC ? (rl_meth *)(void *)m : NULL; }
static Method meth_for(Class c, SEL sel, int cls_method) {
    RLProxy *p = rl_as_proxy((id)c); if (!p) return c && sel ? (cls_method ? class_getClassMethod(c, sel) : class_getInstanceMethod(c, sel)) : NULL;
    uint64_t rc = p.remote; if (!rc || !sel) return NULL;
    uint64_t rm = rl_c(cls_method ? "class_getClassMethod" : "class_getInstanceMethod", 2, rc, rl_sel(sel_getName(sel))); if (!rm) return NULL;
    NSString *types = rl_string(rl_c("method_getTypeEncoding", 1, rm)); if (!types) return NULL;
    rl_meth *t = calloc(1, sizeof *t); t->magic = ME_MAGIC; strlcpy(t->types, types.UTF8String, sizeof t->types);
    @synchronized (RLProxy.class) { if (!g_meths) g_meths = [NSMutableDictionary dictionary]; g_meths[@((uint64_t)(void *)t)] = @YES; }
    return (Method)(void *)t;
}
// %property: Logos adds the getter and the setter as methods (rl_class_addMethod) and declares the property; the
// declaration is only a description and is left out for a class of SpringBoard.
BOOL rl_class_addProperty(Class c, const char *name, const objc_property_attribute_t *attrs, unsigned int count) { return rl_as_proxy((id)c) ? YES : class_addProperty(c, name, attrs, count); }
Method rl_class_getInstanceMethod(Class c, SEL sel) { return meth_for(c, sel, 0); }
Method rl_class_getClassMethod(Class c, SEL sel) { return meth_for(c, sel, 1); }
const char *rl_method_getTypeEncoding(Method m) { rl_meth *t = meth_of(m); return t ? t->types : m ? method_getTypeEncoding(m) : NULL; }
static char *meth_type(Method m, int index) {       // index -1: the return type
    rl_meth *t = meth_of(m); if (!t) return NULL;
    @try { NSMethodSignature *sig = [NSMethodSignature signatureWithObjCTypes:t->types]; if (index >= (int)sig.numberOfArguments) return NULL;
        const char *a = index < 0 ? sig.methodReturnType : [sig getArgumentTypeAtIndex:index]; return a ? strdup(a) : NULL; } @catch (id e) { return NULL; }
}
char *rl_method_copyArgumentType(Method m, unsigned int index) { return meth_of(m) ? meth_type(m, (int)index) : m ? method_copyArgumentType(m, index) : NULL; }
char *rl_method_copyReturnType(Method m) { return meth_of(m) ? meth_type(m, -1) : m ? method_copyReturnType(m) : NULL; }
unsigned int rl_method_getNumberOfArguments(Method m) {
    rl_meth *t = meth_of(m); if (!t) return m ? method_getNumberOfArguments(m) : 0;
    @try { return (unsigned int)[NSMethodSignature signatureWithObjCTypes:t->types].numberOfArguments; } @catch (id e) { return 0; }
}

// ---------------- UIKit's C functions on an image of SpringBoard ----------------
NSData *rl_UIImagePNGRepresentation(UIImage *image) { RLProxy *p = rl_as_proxy(image); if (!p) return (UIImagePNGRepresentation)(image); uint64_t r = p.remote; return r ? rl_import(c_retained("UIImagePNGRepresentation", r, 0), 0, 1) : nil; }
NSData *rl_UIImageJPEGRepresentation(UIImage *image, CGFloat quality) {
    RLProxy *p = rl_as_proxy(image); if (!p) return (UIImageJPEGRepresentation)(image, quality); uint64_t r = p.remote; if (!r) return nil;
    uint8_t f[RL_FRAME] = {0}, ret[RL_FRAME] = {0}; RL_X(f, 0) = r; memcpy(RL_Q(f, 0), &quality, 8); return rl_raw(rl_fn("UIImageJPEGRepresentation"), f, RL_FRAME, ret, 1) ? nil : rl_import(RL_X(ret, 0), 0, 1);
}

// ---------------- associated objects ----------------
id rl_objc_getAssociatedObject(id o, const void *key) {
    RLProxy *p = rl_as_proxy(o); if (!p) return objc_getAssociatedObject(o, key);
    BOOL hit = NO; id v = rl_assoc_cached(p, key, &hit); if (hit) return v;
    uint64_t r = p.remote; v = r ? rl_import(c_retained("objc_getAssociatedObject", r, (uint64_t)key), 0, 1) : nil; rl_assoc_store(p, key, v); return v;
}
void rl_objc_setAssociatedObject(id o, const void *key, id value, objc_AssociationPolicy policy) {
    RLProxy *p = rl_as_proxy(o); if (!p) { objc_setAssociatedObject(o, key, value, policy); return; }
    uint64_t r = p.remote; if (!r) return; NSMutableArray *owned = [NSMutableArray array]; rl_c("objc_setAssociatedObject", 4, r, (uint64_t)key, rl_export(value, owned), (uint64_t)policy); rl_release_owned(owned);
    rl_assoc_store(p, key, value);
}

void rl_tweakrt_reset(void) {
    if (g_toks) @synchronized (g_toks) {
        for (NSNumber *key in g_toks) {
            rl_ivar *t = (rl_ivar *)(void *)key.unsignedLongLongValue;
            if (t->isobj && t->cell) CFRelease(t->cell);
            free(t);
        }
        [g_toks removeAllObjects];
    }
    if (g_meths) @synchronized (RLProxy.class) {
        for (NSNumber *key in g_meths) free((void *)key.unsignedLongLongValue);
        [g_meths removeAllObjects];
    }
}

// ---------------- files the sandbox keeps from this app ----------------
// +[NSDictionary dictionaryWithContentsOfFile:] and friends: when the local read gives nothing, SpringBoard reads
// the file (a tweak expects SpringBoard's view of the file system) and the result is copied.
static id remote_read(const char *cls, const char *sel, NSString *path) {
    if (!g_rl_ready || g_inj_local || ![path isKindOfClass:NSString.class] || ![path hasPrefix:@"/"] || [path hasPrefix:NSHomeDirectory()]) return nil;
    NSMutableArray *owned = [NSMutableArray array]; uint64_t r = rl_m_retained(rl_class(cls), sel, 1, rl_export(path, owned)); rl_release_owned(owned); return r ? rl_import(r, 0, 1) : nil;
}
static void swizzle_one(Class c, const char *cname, SEL sel) {
    Method m = class_getClassMethod(c, sel); if (!m) return; id (*orig)(id, SEL, NSString *) = (void *)method_getImplementation(m); const char *sn = sel_getName(sel);
    method_setImplementation(m, imp_implementationWithBlock(^id(id cls, NSString *path) { id o = orig(cls, sel, path); return o ?: remote_read(cname, sn, path); }));
}
static void swizzle_file_readers(void) {
    static dispatch_once_t once; dispatch_once(&once, ^{
        swizzle_one(NSDictionary.class, "NSDictionary", @selector(dictionaryWithContentsOfFile:)); swizzle_one(NSArray.class, "NSArray", @selector(arrayWithContentsOfFile:));
        swizzle_one(NSData.class, "NSData", @selector(dataWithContentsOfFile:)); });
}
