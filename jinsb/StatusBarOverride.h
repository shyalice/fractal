#import <Foundation/Foundation.h>

/// Persistent iOS 27 carrier-name archive. Empty input leaves that SIM
/// untouched; reset restores the archive that existed before our first write.
BOOL statusbar_carrier_apply(NSString *primary, NSString *secondary, NSString **error);
BOOL statusbar_carrier_reset(NSString **error);
NSData *statusbar_carrier_archive_data(NSString *primary, NSString *secondary);
