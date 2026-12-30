//
//  NJLiveSecondGetListV2DataItem.m
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/12/30.
//

#import "NJLiveSecondGetListV2DataItem.h"
#import "NJCommonDefine.h"

@interface NJLiveSecondGetListV2DataItem ()


@end

@implementation NJLiveSecondGetListV2DataItem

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
    
}

#pragma mark - Override Methods

- (NSString *)url {
    return @"https://api.live.bilibili.com/xlive/app-interface/v2/second/getListV2";
}

- (NSData *)handleWithData:(NSData *)data
                  response:(NSURLResponse *)response {
    NSError *error = nil;
    id jsonObject = [NSJSONSerialization JSONObjectWithData:data
                                                   options:NSJSONReadingMutableContainers
                                                     error:&error];
    if ([jsonObject isKindOfClass:[NSMutableDictionary class]]) {
        NSMutableDictionary *allDataDic = (NSMutableDictionary *)jsonObject;
        // banner
        if ([allDataDic[@"data"][@"banner"] isKindOfClass:[NSMutableArray class]]) {
            allDataDic[@"data"][@"banner"] = nil;
        }
        // 次级分区
        if ([allDataDic[@"data"][@"new_tags"] isKindOfClass:[NSMutableArray class]]) {
            allDataDic[@"data"][@"new_tags"] = nil;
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


