#import "KTMRootListController.h"

@implementation KTMRootListController

- (id)specifiers
{
    if (_specifiers == nil) {
        _specifiers = [self loadSpecifiersFromPlistName:@"Root" target:self];
    }
    return _specifiers;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.navigationItem.title = @"KeyThemeX";
}

@end
