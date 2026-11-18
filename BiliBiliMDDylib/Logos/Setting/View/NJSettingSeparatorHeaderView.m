//
//  NJSettingSeparatorHeaderView.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/8/12.
//

#import "NJSettingSeparatorHeaderView.h"
#import "UIColor+NJColor.h"
#import "View+MASAdditions.h"

@interface NJSettingSeparatorHeaderView ()

/// 标题
@property (nonatomic, strong, readwrite) UILabel *titleLabel;
/// 分割线
@property (nonatomic, strong) UIView *separatorView;
/// 数据
@property (nonatomic, strong, readwrite) NJSettingSectionHeaderViewModel *viewModel;

@end

@implementation NJSettingSeparatorHeaderView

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
    
    [self setupTitleLabel];
    
    [self setupSeparatorView];
}

- (void)setupTitleLabel {
    self.titleLabel = [[UILabel alloc] init];
    [self.contentView addSubview:self.titleLabel];
    self.titleLabel.font = [UIFont systemFontOfSize:12];
    self.titleLabel.textColor = [UIColor nj_colorWithLight:[UIColor nj_colorWithHexString:@"#9499a0"]
                                                      dark:[UIColor nj_colorWithHexString:@"#757a81"]];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_offset(15.0);
        make.bottom.mas_offset(-6.0);
    }];
}

- (void)setupSeparatorView {
    UIView *separatorView = [[UIView alloc] init];
    self.separatorView = separatorView;
    [self.contentView addSubview:separatorView];
    separatorView.backgroundColor = [UIColor nj_colorWithLight:[UIColor nj_colorWithHexString:@"#e3e5e7"]
                                                 dark:[UIColor nj_colorWithHexString:@"#2f3134"]];
    [separatorView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(self.contentView);
        make.height.mas_equalTo(0.333);
        make.bottom.mas_equalTo(self.contentView.mas_bottom);
    }];
}

#pragma mark - Override Methods

#pragma mark - Public Methods

- (void)bindViewModel:(NJSettingSectionHeaderViewModel *)viewModel {
    self.viewModel = viewModel;
    self.titleLabel.text = viewModel.title;
    self.titleLabel.hidden = viewModel.hideTitle;
}

#pragma mark - Private Methods

#pragma mark - Property Methods

@end
