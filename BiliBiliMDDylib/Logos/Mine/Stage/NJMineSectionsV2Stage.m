//
//  NJMineSectionsV2Stage.m
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/8/20.
//

#import "NJMineSectionsV2Stage.h"
#import "NJMineDataHandler.h"
#import "NJCommonDefine.h"

@interface NJMineSectionsV2Stage ()

/// 数据处理器
@property (nonatomic, strong) NJMineDataHandler *dataHandler;

@end

@implementation NJMineSectionsV2Stage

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
    self.dataHandler = [[NJMineDataHandler alloc] init];
}

#pragma mark - Override Methods

#pragma mark - Public Methods

#pragma mark - Private Methods

#pragma mark - NJPipelineStage

- (nullable id)processInput:(nullable id)input error:(NSError *__autoreleasing  _Nullable * _Nullable)error {
    if (![input isKindOfClass:[NSDictionary class]]) {
        if (error) {
            *error = [NSError errorWithDomain:@"NJPipelineError"
                                         code:1001
                                     userInfo:@{
                                         NSLocalizedDescriptionKey:
                                             @"Invalid input type"
                                     }];
        }
        return nil;
    }
    
    NSDictionary *bizData = (NSDictionary *)input;
    if ([bizData[@"sections_v2"] isKindOfClass:[NSMutableArray class]] &&
        !NJ_UNUSED_SERVICE_VALUE) {
        NSMutableArray *dataArr = bizData[@"sections_v2"];
        NSArray *dataHandled = [self.dataHandler handleData:dataArr];
        [dataArr removeAllObjects];
        [dataArr addObjectsFromArray:dataHandled];
    }
    return bizData;
}

#pragma mark - Property Methods

@end
