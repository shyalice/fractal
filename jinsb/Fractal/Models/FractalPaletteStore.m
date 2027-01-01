#import "FractalPaletteStore.h"

static NSString *const PaletteKey = @"palette";
static NSString *const LegacyPaletteKey = @"FractalHomePalette";

static NSNumber *ValidPaletteNumber(id value) {
    if (![value isKindOfClass:NSNumber.class]) {
        return nil;
    }
    NSInteger index = [value integerValue];
    if (index < FractalPaletteViolet || index >= FractalPaletteCount || ![value isEqualToNumber:@(index)]) {
        return nil;
    }
    return value;
}

FractalPalette FractalReadPalette(NSURL *fileURL, NSUserDefaults *legacyDefaults) {
    NSDictionary *contents = fileURL ? [NSDictionary dictionaryWithContentsOfURL:fileURL error:NULL] : nil;
    NSNumber *saved = ValidPaletteNumber(contents[PaletteKey]);
    if (saved) {
        return (FractalPalette)saved.integerValue;
    }

    NSNumber *legacy = ValidPaletteNumber([legacyDefaults objectForKey:LegacyPaletteKey]);
    if (legacy && fileURL) {
        FractalWritePalette((FractalPalette)legacy.integerValue, fileURL, NULL);
    }
    return legacy ? (FractalPalette)legacy.integerValue : FractalPaletteViolet;
}

BOOL FractalWritePalette(FractalPalette palette, NSURL *fileURL, NSError **error) {
    if (palette < FractalPaletteViolet || palette >= FractalPaletteCount || !fileURL) {
        return NO;
    }

    NSDictionary *contents = @{PaletteKey: @(palette)};
    NSData *data = [NSPropertyListSerialization dataWithPropertyList:contents
                                                             format:NSPropertyListBinaryFormat_v1_0
                                                            options:0 error:error];
    return data && [data writeToURL:fileURL options:NSDataWritingAtomic error:error];
}
