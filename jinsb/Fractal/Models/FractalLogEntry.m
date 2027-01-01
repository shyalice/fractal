#import "FractalLogEntry.h"

@implementation FractalLogEntry

- (instancetype)initWithMessage:(NSString *)message kind:(FractalLogKind)kind {
    self = [super init];
    if (self) {
        _message = [message copy];
        _kind = kind;
    }
    return self;
}

- (NSArray<NSString *> *)displayFragments {
    static const NSUInteger fragmentLimit = 1024;
    static const NSUInteger breakSearchLength = 128;
    if (self.message.length <= fragmentLimit) {
        return @[self.message];
    }
    NSMutableArray<NSString *> *fragments = [NSMutableArray array];
    NSUInteger start = 0;
    while (start < self.message.length) {
        NSUInteger end = MIN(start + fragmentLimit, self.message.length);
        if (end < self.message.length) {
            NSRange search = NSMakeRange(end - breakSearchLength, breakSearchLength);
            NSRange space = [self.message rangeOfCharacterFromSet:NSCharacterSet.whitespaceAndNewlineCharacterSet
                                                         options:NSBackwardsSearch range:search];
            if (space.location != NSNotFound) {
                end = NSMaxRange(space);
            }
            NSRange cluster = [self.message rangeOfComposedCharacterSequenceAtIndex:end];
            if (cluster.location < end) {
                end = NSMaxRange(cluster);
            }
        }
        [fragments addObject:[self.message substringWithRange:NSMakeRange(start, end - start)]];
        start = end;
    }
    return fragments;
}

@end
