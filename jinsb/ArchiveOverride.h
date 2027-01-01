#import <Foundation/Foundation.h>

typedef NSData * (^ArchiveOverrideBuilder)(NSDictionary *values, NSString **error);

void archive_override_register_builder(NSString *format, ArchiveOverrideBuilder builder);
NSData *archive_override_build(NSString *format, NSDictionary *values, NSString **error);
BOOL archive_override_apply(NSString *path, NSData *archive, NSString **error);
BOOL archive_override_reset(NSString *path, NSString **error);
