#import "CarrierArchive.h"
#import "ArchiveOverride.h"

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

static STStatusBarDataCellularEntry *carrier_entry(NSString *name) {
    STStatusBarDataCellularEntry *e = [STStatusBarDataCellularEntry new]; e.string = name; e.crossfadeString = name;
    e.enabled = YES; e.status = 5; return e;
}
static NSData *carrier_data(NSString *primary, NSString *secondary) {
    _SBSystemStatusStatusBarOverridesArchiveRecord *root = [_SBSystemStatusStatusBarOverridesArchiveRecord new];
    STStatusBarData *data = [STStatusBarData new];
    if (primary.length) data.cellularEntry = carrier_entry([primary substringToIndex:MIN(primary.length, 64)]);
    if (secondary.length) data.secondaryCellularEntry = carrier_entry([secondary substringToIndex:MIN(secondary.length, 64)]);
    root.statusBarData = data; root.suppressedBackgroundActivityIdentifiers = [NSSet set];
    return [NSKeyedArchiver archivedDataWithRootObject:root requiringSecureCoding:NO error:nil];
}
void carrier_archive_register(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        archive_override_register_builder(@"statusbar-carrier", ^NSData *(NSDictionary *values, NSString **error) {
            NSData *data = carrier_data(values[@"primary"], values[@"secondary"]);
            if (!data && error) *error = @"could not encode archive";
            return data;
        });
    });
}
