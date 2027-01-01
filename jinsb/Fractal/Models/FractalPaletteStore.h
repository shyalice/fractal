#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, FractalPalette) {
    FractalPaletteViolet,
    FractalPaletteIndigo,
    FractalPalettePlum,
    FractalPaletteCount
};

FractalPalette FractalReadPalette(NSURL *fileURL, NSUserDefaults *legacyDefaults);
BOOL FractalWritePalette(FractalPalette palette, NSURL *fileURL, NSError **error);
