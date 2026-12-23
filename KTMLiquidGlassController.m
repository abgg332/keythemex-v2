#import "KTMLiquidGlassController.h"

static NSString * const kKTMPrefsDomain = @"com.wkk.keythemex";
static NSString * const kKTMPrefsChangedNote = @"com.wkk.keythemex/PrefsChanged";

@interface PSListController (KTMLiquidPrivate)
- (NSArray *)loadSpecifiersFromPlistName:(NSString *)name specifiers:(NSArray *)specifiers;
@end

@implementation KTMLiquidGlassController

- (instancetype)init
{
    if ((self = [super init])) {
        self.title = @"液态键盘";
    }
    return self;
}

- (NSArray *)specifiers
{
    if (!_specifiers) {
        // LiquidGlass.plist 是 {title, items} 结构的标准设置页描述，交给 Preferences 解析
        _specifiers = (NSMutableArray *)[self loadSpecifiersFromPlistName:@"LiquidGlass" specifiers:nil];
    }
    return _specifiers;
}

- (id)readPreferenceValue:(PSSpecifier *)specifier
{
    NSString *key = [specifier propertyForKey:@"key"];
    if (!key.length) return nil;

    CFPropertyListRef v = CFPreferencesCopyAppValue((__bridge CFStringRef)key,
                                                    (__bridge CFStringRef)kKTMPrefsDomain);
    if (v) return (__bridge_transfer id)v;
    return [specifier propertyForKey:@"default"];
}

- (void)setPreferenceValue:(id)value specifier:(PSSpecifier *)specifier
{
    NSString *key = [specifier propertyForKey:@"key"];
    if (!key.length) return;

    CFPreferencesSetAppValue((__bridge CFStringRef)key,
                             (__bridge CFPropertyListRef)value,
                             (__bridge CFStringRef)kKTMPrefsDomain);
    CFPreferencesAppSynchronize((__bridge CFStringRef)kKTMPrefsDomain);
    CFNotificationCenterPostNotification(CFNotificationCenterGetDarwinNotifyCenter(),
                                         (__bridge CFStringRef)kKTMPrefsChangedNote,
                                         NULL, NULL, YES);
}

@end
