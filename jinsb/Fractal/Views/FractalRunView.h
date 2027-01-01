#import <UIKit/UIKit.h>
#import "../Models/FractalLogEntry.h"

@interface FractalRunView : UIView
@property (nonatomic) CGFloat actionTop;
@property (nonatomic, getter=isActive) BOOL active;
@property (nonatomic) BOOL behindCard;
@property (nonatomic, copy, nullable) void (^selectLogEntry)(FractalLogEntry * _Nullable entry);
@property (nonatomic, copy, nullable) void (^scrollingEnded)(void);
- (BOOL)isUserScrolling;
- (void)setPreviewComplete:(BOOL)complete animated:(BOOL)animated;
- (void)setKeepsRunning:(BOOL)keepRunning;
- (void)resetLogs;
- (void)appendLogEntries:(NSArray<FractalLogEntry *> * _Nonnull)entries;
@end
