#import "ArchiveOverride.h"
#import "Kernel.h"
#import <CommonCrypto/CommonDigest.h>
#include <errno.h>
#include <fcntl.h>
#include <string.h>
#include <unistd.h>

static NSMutableDictionary<NSString *, ArchiveOverrideBuilder> *builders(void) {
    static NSMutableDictionary *d;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ d = [NSMutableDictionary dictionary]; });
    return d;
}

void archive_override_register_builder(NSString *format, ArchiveOverrideBuilder builder) {
    if (!format.length || !builder) return;
    @synchronized (builders()) { builders()[format] = [builder copy]; }
}

NSData *archive_override_build(NSString *format, NSDictionary *values, NSString **error) {
    ArchiveOverrideBuilder builder;
    @synchronized (builders()) { builder = [builders()[format] copy]; }
    if (!builder) {
        if (error) *error = [NSString stringWithFormat:@"unsupported archive format: %@", format ?: @"(none)"];
        return nil;
    }
    return builder(values ?: @{}, error);
}

static NSString *backup_path(NSString *target) {
    NSString *d = [NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"ArchiveOverride"];
    [NSFileManager.defaultManager createDirectoryAtPath:d withIntermediateDirectories:YES attributes:nil error:nil];
    NSString *name = target.lastPathComponent.length ? target.lastPathComponent : @"archive";
    NSData *input = [target dataUsingEncoding:NSUTF8StringEncoding];
    unsigned char digest[CC_SHA256_DIGEST_LENGTH];
    CC_SHA256(input.bytes, (CC_LONG)input.length, digest);
    NSMutableString *key = [NSMutableString stringWithCapacity:CC_SHA256_DIGEST_LENGTH * 2];
    for (NSUInteger i = 0; i < CC_SHA256_DIGEST_LENGTH; i++) [key appendFormat:@"%02x", digest[i]];
    return [d stringByAppendingPathComponent:[NSString stringWithFormat:@"%@.%@.backup", name, key]];
}

static BOOL write_data(NSData *data, NSString *path, NSString **error) {
    int fd = open(path.fileSystemRepresentation, O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (fd < 0) {
        if (error) *error = [NSString stringWithFormat:@"open failed (%d): %s", errno, strerror(errno)];
        return NO;
    }
    const uint8_t *p = data.bytes;
    NSUInteger left = data.length;
    int saved = 0;
    while (left) {
        ssize_t n = write(fd, p, left);
        if (n <= 0) { saved = errno; break; }
        p += n;
        left -= (NSUInteger)n;
    }
    close(fd);
    if (saved && error) *error = [NSString stringWithFormat:@"write failed (%d): %s", saved, strerror(saved)];
    return saved == 0;
}

static BOOL file_op(NSString *target, BOOL reset, NSData *archive, NSString **error) {
    if (!target.length) {
        if (error) *error = @"archive path is empty";
        return NO;
    }
    NSString *backup = backup_path(target);
    __block BOOL ok = NO;
    __block NSString *why;
    int session = kernel_run_file_operation(^{
        NSFileManager *fm = NSFileManager.defaultManager;
        NSError *e = nil;
        if (reset) {
            NSData *old = [NSData dataWithContentsOfFile:backup];
            if (old) {
                ok = write_data(old, target, &why);
                if (ok) [fm removeItemAtPath:backup error:nil];
            } else if (![fm fileExistsAtPath:target]) {
                ok = YES;
            } else {
                ok = [fm removeItemAtPath:target error:&e];
            }
            if (!ok && e) why = e.localizedDescription;
            return;
        }
        if (!archive.length) {
            why = @"archive data is empty";
            return;
        }
        if (![fm fileExistsAtPath:backup] && [fm fileExistsAtPath:target]) {
            NSData *old = [NSData dataWithContentsOfFile:target];
            if (!old || ![old writeToFile:backup options:NSDataWritingAtomic error:&e]) {
                why = e.localizedDescription ?: @"could not save the original archive";
                return;
            }
        }
        ok = write_data(archive, target, &why);
    });
    if (!ok && !why) why = session ? [NSString stringWithFormat:@"kernel session failed (%d)", session] : @"file operation failed";
    if (!ok && error) *error = why;
    return session == 0 && ok;
}

BOOL archive_override_apply(NSString *path, NSData *archive, NSString **error) {
    return file_op(path, NO, archive, error);
}

BOOL archive_override_reset(NSString *path, NSString **error) {
    return file_op(path, YES, nil, error);
}
