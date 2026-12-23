#import "KTMLiquidGlassController.h"

@implementation KTMLiquidGlassController

- (id)specifiers
{
    // 从 LiquidGlass.plist 加载液态键盘子页 specifiers
    static NSArray *cached = nil;
    if (!cached) {
        NSBundle *bundle = [NSBundle bundleForClass:[self class]];
        NSString *path = [bundle pathForResource:@"LiquidGlass" ofType:@"plist"];
        if (path) {
            cached = [[NSArray alloc] initWithContentsOfFile:path];
        }
    }
    return cached ?: [super specifiers];
}

- (id)getValueForSpecifier:(PSSpecifier *)specifier
{
    id key = [specifier propertyForKey:@"key"];
    return key ? [[NSUserDefaults standardUserDefaults] objectForKey:key] : nil;
}

- (void)setValue:(id)value forSpecifier:(PSSpecifier *)specifier
{
    id key = [specifier propertyForKey:@"key"];
    if (key) {
        [[NSUserDefaults standardUserDefaults] setObject:value forKey:key];
        [[NSUserDefaults standardUserDefaults] synchronize];
    }
}

@end
