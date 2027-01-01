#import "FractalAppModel.h"

@implementation FractalApp

- (instancetype)initWithName:(NSString *)name bundle:(NSString *)bundle symbol:(NSString *)symbol
                       color:(NSUInteger)color tweaks:(NSArray<NSString *> *)tweaks {
    self = [super init];
    if (self) {
        _name = [name copy];
        _bundleIdentifier = [bundle copy];
        _symbol = [symbol copy];
        _iconColor = color;
        _tweaks = [tweaks copy];
    }
    return self;
}

@end

@interface FractalAppCatalog ()
@property (nonatomic) NSURL *fileURL;
@property (nonatomic) NSMutableDictionary<NSString *, NSArray<NSString *> *> *selections;
@end

@implementation FractalAppCatalog

- (instancetype)initWithApps:(NSArray<FractalApp *> *)apps fileURL:(NSURL *)fileURL {
    self = [super init];
    if (self) {
        _fileURL = fileURL;
        NSArray<FractalApp *> *input = apps ?: @[];
        _apps = [input sortedArrayUsingComparator:^NSComparisonResult(FractalApp *a, FractalApp *b) {
            BOOL aHasTweaks = a.tweaks.count > 0, bHasTweaks = b.tweaks.count > 0;
            if (aHasTweaks != bHasTweaks) return aHasTweaks ? NSOrderedAscending : NSOrderedDescending;
            NSComparisonResult names = [a.name localizedCaseInsensitiveCompare:b.name];
            return names == NSOrderedSame ? [a.bundleIdentifier localizedCaseInsensitiveCompare:b.bundleIdentifier] : names;
        }];
        NSUInteger pinned = 0;
        for (FractalApp *app in _apps) if (app.tweaks.count) pinned++;
        _withTweaksCount = pinned;
        _selections = [NSMutableDictionary dictionary];
        NSDictionary *saved = fileURL ? [NSDictionary dictionaryWithContentsOfURL:fileURL error:NULL] : nil;
        for (FractalApp *app in _apps) {
            NSArray *stored = saved[app.bundleIdentifier];
            if (![stored isKindOfClass:NSArray.class]) {
                _selections[app.bundleIdentifier] = @[];
                continue;
            }

            NSMutableArray<NSString *> *valid = [NSMutableArray array];
            for (NSString *tweak in app.tweaks) {
                if ([stored containsObject:tweak]) {
                    [valid addObject:tweak];
                }
            }
            _selections[app.bundleIdentifier] = valid;
        }
    }
    return self;
}

- (void)seedEnabledTweaks:(NSArray<NSString *> *)tweaks forApp:(FractalApp *)app {
    if (!app || ![self.apps containsObject:app]) return;
    NSMutableArray *ordered = [NSMutableArray array];
    for (NSString *name in app.tweaks) if ([tweaks containsObject:name]) [ordered addObject:name];
    self.selections[app.bundleIdentifier] = ordered;
}

- (BOOL)isTweakEnabled:(NSString *)tweak forApp:(FractalApp *)app {
    return [self.selections[app.bundleIdentifier] containsObject:tweak];
}

- (NSArray<NSString *> *)enabledTweaksForApp:(FractalApp *)app {
    return [self.selections[app.bundleIdentifier] copy] ?: @[];
}

- (BOOL)setTweak:(NSString *)tweak enabled:(BOOL)enabled forApp:(FractalApp *)app {
    if (![app.tweaks containsObject:tweak] || ![self.apps containsObject:app]) {
        return NO;
    }
    NSArray *previous = self.selections[app.bundleIdentifier];
    NSMutableSet *selection = [NSMutableSet setWithArray:previous];
    if (enabled) {
        [selection addObject:tweak];
    } else {
        [selection removeObject:tweak];
    }
    NSMutableArray *ordered = [NSMutableArray array];
    for (NSString *name in app.tweaks) {
        if ([selection containsObject:name]) {
            [ordered addObject:name];
        }
    }
    self.selections[app.bundleIdentifier] = ordered;
    NSData *data = [NSPropertyListSerialization dataWithPropertyList:self.selections format:NSPropertyListBinaryFormat_v1_0
                                                            options:0 error:NULL];
    if (!data || !self.fileURL || ![data writeToURL:self.fileURL options:NSDataWritingAtomic error:NULL]) {
        self.selections[app.bundleIdentifier] = previous;
        return NO;
    }
    return YES;
}

@end
