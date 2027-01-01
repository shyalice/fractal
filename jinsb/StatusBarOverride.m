// App-side API used by source tweaks. This is intentionally not a tweak or a
// constructor: it only runs when the user presses Apply/Reset in the package UI.
#import "StatusBarOverride.h"
#import "Kernel.h"
#include <errno.h>
#include <fcntl.h>
#include <string.h>
#include <unistd.h>

static NSString *const kArchivePath = @"/private/var/mobile/Library/SpringBoard/StatusBarOverrides.archive";

@interface STStatusBarDataEntry : NSObject @end
@implementation STStatusBarDataEntry @end
@interface STStatusBarDataIntegerEntry : STStatusBarDataEntry @end
@implementation STStatusBarDataIntegerEntry @end
@interface STStatusBarDataNetworkEntry : STStatusBarDataIntegerEntry @end
@implementation STStatusBarDataNetworkEntry @end
@interface STStatusBarDataCellularEntry : STStatusBarDataNetworkEntry
@property(nonatomic, copy) NSString *string, *crossfadeString, *badgeString, *suffixString;
@property(nonatomic) BOOL callForwardingEnabled, enabled, isBootstrapCellular, lowDataModeActive, showsSOSWhenDisabled, sosAvailable, wifiCallingEnabled;
@property(nonatomic) NSInteger displayRawValue, numberSharingState, rawValue, status, type;
@end
@implementation STStatusBarDataCellularEntry
- (void)encodeWithCoder:(NSCoder *)c {
    if (_string) [c encodeObject:_string forKey:@"string"];
    if (_crossfadeString) [c encodeObject:_crossfadeString forKey:@"crossfadeString"];
    if (_badgeString) [c encodeObject:_badgeString forKey:@"badgeString"];
    [c encodeBool:_callForwardingEnabled forKey:@"callForwardingEnabled"]; [c encodeInteger:_displayRawValue forKey:@"displayRawValue"];
    [c encodeBool:_enabled forKey:@"enabled"]; [c encodeBool:_isBootstrapCellular forKey:@"isBootstrapCellular"];
    [c encodeBool:_lowDataModeActive forKey:@"lowDataModeActive"]; [c encodeInteger:_numberSharingState forKey:@"numberSharingState"];
    [c encodeInteger:_rawValue forKey:@"rawValue"]; [c encodeBool:_showsSOSWhenDisabled forKey:@"showsSOSWhenDisabled"];
    [c encodeBool:_sosAvailable forKey:@"sosAvailable"]; [c encodeInteger:_status forKey:@"status"];
    if (_suffixString) [c encodeObject:_suffixString forKey:@"suffixString"];
    [c encodeInteger:_type forKey:@"type"]; [c encodeBool:_wifiCallingEnabled forKey:@"wifiCallingEnabled"];
}
@end
@interface STStatusBarData : NSObject
@property(nonatomic, strong) STStatusBarDataCellularEntry *cellularEntry, *secondaryCellularEntry;
@end
@implementation STStatusBarData
- (void)encodeWithCoder:(NSCoder *)c {
    if (_cellularEntry) [c encodeObject:_cellularEntry forKey:@"cellularEntry"];
    if (_secondaryCellularEntry) [c encodeObject:_secondaryCellularEntry forKey:@"secondaryCellularEntry"];
}
@end
@interface _SBSystemStatusStatusBarOverridesArchiveRecord : NSObject
@property(nonatomic, strong) STStatusBarData *statusBarData;
@property(nonatomic, strong) NSSet *suppressedBackgroundActivityIdentifiers;
@end
@implementation _SBSystemStatusStatusBarOverridesArchiveRecord
- (void)encodeWithCoder:(NSCoder *)c {
    [c encodeObject:_statusBarData forKey:@"statusBarData"];
    [c encodeObject:_suppressedBackgroundActivityIdentifiers forKey:@"suppressedBackgroundActivityIdentifiers"];
}
@end

static STStatusBarDataCellularEntry *entry(NSString *name) {
    STStatusBarDataCellularEntry *e = [STStatusBarDataCellularEntry new]; e.string = name; e.crossfadeString = name;
    e.enabled = YES; e.status = 5; return e;
}
NSData *statusbar_carrier_archive_data(NSString *primary, NSString *secondary) {
    _SBSystemStatusStatusBarOverridesArchiveRecord *root = [_SBSystemStatusStatusBarOverridesArchiveRecord new];
    STStatusBarData *data = [STStatusBarData new];
    if (primary.length) data.cellularEntry = entry([primary substringToIndex:MIN(primary.length, 64)]);
    if (secondary.length) data.secondaryCellularEntry = entry([secondary substringToIndex:MIN(secondary.length, 64)]);
    root.statusBarData = data; root.suppressedBackgroundActivityIdentifiers = [NSSet set];
    return [NSKeyedArchiver archivedDataWithRootObject:root requiringSecureCoding:NO error:nil];
}
static NSString *backup_path(void) {
    NSString *d = [NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"StatusBarOverride"];
    [NSFileManager.defaultManager createDirectoryAtPath:d withIntermediateDirectories:YES attributes:nil error:nil];
    return [d stringByAppendingPathComponent:@"StatusBarOverrides.archive.backup"];
}
static BOOL write_data(NSData *data, NSString *path, NSString **error) {
    int fd = open(path.fileSystemRepresentation, O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (fd < 0) { if (error) *error = [NSString stringWithFormat:@"open failed (%d): %s", errno, strerror(errno)]; return NO; }
    const uint8_t *p = data.bytes; NSUInteger left = data.length; int saved = 0;
    while (left) { ssize_t n = write(fd, p, left); if (n <= 0) { saved = errno; break; } p += n; left -= (NSUInteger)n; }
    close(fd); if (saved && error) *error = [NSString stringWithFormat:@"write failed (%d): %s", saved, strerror(saved)]; return saved == 0;
}
static BOOL file_op(BOOL reset, NSData *archive, NSString **error) {
    NSString *backup = backup_path(); __block BOOL ok = NO; __block NSString *why;
    int session = kernel_run_file_operation(^{
        NSFileManager *fm = NSFileManager.defaultManager; NSError *e = nil;
        if (reset) {
            NSData *old = [NSData dataWithContentsOfFile:backup];
            if (old) { ok = write_data(old, kArchivePath, &why); if (ok) [fm removeItemAtPath:backup error:nil]; }
            else if (![fm fileExistsAtPath:kArchivePath]) ok = YES;
            else ok = [fm removeItemAtPath:kArchivePath error:&e];
            if (!ok && e) why = e.localizedDescription; return;
        }
        if (!archive.length) { why = @"could not build carrier archive"; return; }
        if (![fm fileExistsAtPath:backup] && [fm fileExistsAtPath:kArchivePath]) {
            NSData *old = [NSData dataWithContentsOfFile:kArchivePath];
            if (!old || ![old writeToFile:backup options:NSDataWritingAtomic error:&e]) { why = e.localizedDescription ?: @"could not save the original archive"; return; }
        }
        ok = write_data(archive, kArchivePath, &why);
    });
    if (!ok && !why) why = session ? [NSString stringWithFormat:@"kernel session failed (%d)", session] : @"file operation failed";
    if (!ok && error) *error = why; return session == 0 && ok;
}
BOOL statusbar_carrier_apply(NSString *primary, NSString *secondary, NSString **error) {
    NSString *p = [primary stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    NSString *s = [secondary stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (!p.length && !s.length) { if (error) *error = @"Enter at least one carrier name, or use Reset."; return NO; }
    return file_op(NO, statusbar_carrier_archive_data(p, s), error);
}
BOOL statusbar_carrier_reset(NSString **error) { return file_op(YES, nil, error); }
