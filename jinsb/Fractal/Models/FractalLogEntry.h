#import <Foundation/Foundation.h>

typedef NS_ENUM(NSUInteger, FractalLogKind) {
    FractalLogKindInfo,
    FractalLogKindStep,
    FractalLogKindCompletion
};

@interface FractalLogEntry : NSObject
@property (nonatomic, readonly, copy) NSString *message;
@property (nonatomic, readonly) FractalLogKind kind;
- (instancetype)initWithMessage:(NSString *)message kind:(FractalLogKind)kind;
- (NSArray<NSString *> *)displayFragments;
@end
