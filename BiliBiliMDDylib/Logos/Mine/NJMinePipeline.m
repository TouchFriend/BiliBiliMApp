//
//  NJMinePipeline.m
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/8/20.
//

#import "NJMinePipeline.h"
#import "NJPipelineStage.h"
#import "NJCommonDefine.h"
#import "NJMineSectionsV2Stage.h"
#import "NJMineModularVipSectionStage.h"

@interface NJMinePipeline ()

/// 需要注册的类
@property (nonatomic, strong) NSArray<Class<NJPipelineStage>> *stageClasses;

@end

@implementation NJMinePipeline

#pragma mark - Life Cycle Methods

- (instancetype)init {
    self = [super init];
    if (self) {
        [self doInit];
    }
    return self;
}

#pragma mark - Do Init

- (void)doInit {
    [self registerStages];
}

- (void)registerStages {
    for (Class<NJPipelineStage> stageClass in self.stageClasses) {
        id<NJPipelineStage> stage = [[stageClass alloc] init];
        [self registerStage:stage];
    }
}

#pragma mark - Override Methods

#pragma mark - Public Methods


/// 处理数据
/// - Parameter tabData: 要处理的数据
/// @return 处理后的数据
- (NSDictionary *)handleData:(NSDictionary *)data {
    NSError *error = nil;
    NSDictionary *dataHandled = [self runWithInput:data error:&error];
    if (error) {
        NSLog(@"%@:%@-%p-%s-error:%@", nj_logPrefix, NSStringFromClass([(id)self class]), self, __FUNCTION__, error);
        return data;
    }
    return dataHandled;
}

#pragma mark - Private Methods

#pragma mark - Property Methods

- (NSArray<Class<NJPipelineStage>> *)stageClasses {
    if (!_stageClasses) {
        _stageClasses = @[[NJMineSectionsV2Stage class],        // 各种服务，比如离线缓存
                          [NJMineModularVipSectionStage class], // 大会员模块
        ];
    }
    return _stageClasses;
}

@end

