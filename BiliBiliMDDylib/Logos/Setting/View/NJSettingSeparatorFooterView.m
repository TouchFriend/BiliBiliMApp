//
//  NJSettingSeparatorFooterView.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/11/12.
//

#import "NJSettingSeparatorFooterView.h"
#import "UIColor+NJColor.h"
#import "View+MASAdditions.h"

@interface NJSettingSeparatorFooterView ()

/// 数据
@property (nonatomic, strong, readwrite) NJSettingSectionFooterViewModel *viewModel;

@end

@implementation NJSettingSeparatorFooterView

#pragma mark - Life Cycle Methods

- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithReuseIdentifier:reuseIdentifier];
    if (self) {
        [self doInit];
    }
    return self;
}


#pragma mark - Do Init

- (void)doInit {
    self.backgroundColor = [UIColor clearColor];
    self.backgroundView = [[UIView alloc] init];
    
}

#pragma mark - Override Methods

#pragma mark - Public Methods

- (void)bindViewModel:(NJSettingSectionFooterViewModel *)viewModel {
    self.viewModel = viewModel;
}

#pragma mark - Private Methods

#pragma mark - Property Methods

@end

