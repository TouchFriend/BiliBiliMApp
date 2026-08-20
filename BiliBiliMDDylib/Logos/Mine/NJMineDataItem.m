//
//  NJMineDataItem.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/1/5.
//

#import "NJMineDataItem.h"
#import "NJCommonDefine.h"
#import "NJMineDataHandler.h"
#import "NJMinePipeline.h"

@interface NJMineDataItem ()

/// 流水线
@property (nonatomic, strong) NJMinePipeline *pipeline;


@end

@implementation NJMineDataItem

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
    self.pipeline = [[NJMinePipeline alloc] init];
}

#pragma mark - Override Methods

- (NSString *)url {
    return @"https://app.bilibili.com/x/v2/account/mine";
}

- (NSData *)handleWithData:(NSData *)data
                  response:(NSURLResponse *)response {
    NSError *error = nil;
    id jsonObject = [NSJSONSerialization JSONObjectWithData:data
                                                   options:NSJSONReadingMutableContainers
                                                     error:&error];
    if ([jsonObject isKindOfClass:[NSMutableDictionary class]]) {
        NSMutableDictionary *allDataDic = (NSMutableDictionary *)jsonObject;
        if ([allDataDic[@"data"] isKindOfClass:[NSMutableDictionary class]]) {
            NSMutableDictionary *dataDic = allDataDic[@"data"];
            NSDictionary *dataHandled = [self.pipeline handleData:dataDic];
            allDataDic[@"data"] = dataHandled;
        }
        NSError *serializationError = nil;
        // 序列化为 JSON Data
        NSData *jsonData = [NSJSONSerialization dataWithJSONObject:allDataDic
                                                          options:0
                                                            error:&serializationError];
        if (serializationError) {
            NSLog(@"%@:JSON 序列化失败: %@", nj_logPrefix, serializationError.localizedDescription);
        } else {
            data = jsonData;
        }
    }
    return data;
}



#pragma mark - Public Methods

#pragma mark - Private Methods

#pragma mark - Property Methods



@end
