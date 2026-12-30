//
//  NJApiDataManger.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/7/3.
//

#import "NJApiDataManger.h"
#import "NJApiDataItem.h"
#import "NSURL+NJPath.h"
#import "NJApiDataItem.h"
#import "NJRcmdCardDataItem.h"
#import "NJLiveIndexFeedDataItem.h"
#import "NJLiveSecondGetListDataItem.h"
#import "NJAnimeChannelDataItem.h"
#import "NJSearchSquareDataItem.h"
#import "NJTabDataItem.h"
#import "NJUpperRcmdDataItem.h"
#import "NJShareChannelsDataItem.h"
#import "NJMineDataItem.h"
#import "NJStoryDataItem.h"
#import "NJSkinDataItem.h"
#import "NJCommonDefine.h"
#import "NJLiveSecondGetListV2DataItem.h"

@interface NJApiDataManger ()

/// 需要注册的类
@property (nonatomic, strong, readonly) NSArray<Class> *itemClasses;
/// 数据处理项
@property (nonatomic, strong) NSMutableDictionary<NSString *, NJApiDataItem*> *itemDic;


@end

@implementation NJApiDataManger

@synthesize itemClasses = _itemClasses;

#pragma mark - Life Cycle Methods

+ (instancetype)sharedInstance {
    static NJApiDataManger *_sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedInstance = [[NJApiDataManger alloc] init];
    });
    return _sharedInstance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        [self doInit];
    }
    return self;
}



#pragma mark - Do Init

- (void)doInit {
    self.itemDic = [NSMutableDictionary dictionary];
    [self registerItems];
}

- (void)registerItems {
    for (Class itemClass in self.itemClasses) {
        NJApiDataItem *item = [[itemClass alloc] init];
        NSString *urlStr = item.url;
        if (urlStr.length == 0) {
            continue;
        }
        self.itemDic[urlStr] = item;
    }
}

#pragma mark - Override Methods

#pragma mark - Public Methods

- (NSData *)handleWithData:(NSData *)data
                  response:(NSURLResponse *)response
                     error:(NSError *)error {
    /*
    if (data) {
        NSString *urlStr = response.URL.nj_fullPath;
        NSError *error = nil;

        id jsonObject = [NSJSONSerialization JSONObjectWithData:data
                                                        options:NSJSONReadingMutableContainers
                                                          error:&error];

        if (!error) {
            NSData *jsonData = [NSJSONSerialization dataWithJSONObject:jsonObject
                                                               options:NSJSONWritingPrettyPrinted
                                                                 error:&error];

            if (!error) {
                NSString *jsonString = [[NSString alloc] initWithData:jsonData
                                                             encoding:NSUTF8StringEncoding];

                if (!error) {
                    NSLog(@"%@:url:%@ \n%@", nj_logPrefix, urlStr, jsonString);
                }
            }
        }

        if (error) {
            NSLog(@"%@:url:%@ error:%@", nj_logPrefix, urlStr, error);
        }
    }
     */
    if (error) {
        return data;
    }
    NSString *urlStr = response.URL.nj_fullPath;
    if (urlStr.length == 0) {
        return data;
    }
    NJApiDataItem *item = self.itemDic[urlStr];
    if (!item) {
        return data;
    }
    NSData *dataHandled = [item handleWithData:data
                                      response:response];
    return dataHandled;
}

#pragma mark - Private Methods

#pragma mark - Property Methods

- (NSArray<Class> *)itemClasses {
    if (!_itemClasses) {
        _itemClasses = @[[NJRcmdCardDataItem class],            // 首页-推荐
                         [NJLiveIndexFeedDataItem class],       // 首页-直播-索引
                         [NJLiveSecondGetListDataItem class],   // 首页-直播-具体板块数据
                         [NJLiveSecondGetListV2DataItem class], // 首页-直播-具体板块数据V2
                         [NJAnimeChannelDataItem class],        // 首页-动画
                         [NJSearchSquareDataItem class],        // 搜索广场
                         [NJTabDataItem class],                 // 首页的版块
                         [NJUpperRcmdDataItem class],           // 详情-你可能感兴趣的up主
                         [NJShareChannelsDataItem class],       // 详情页-分享频道
                         [NJMineDataItem class],                // 我的
                         [NJStoryDataItem class],               // 竖屏模式
                         [NJSkinDataItem class],                // 皮肤
        ];
    }
    return _itemClasses;
}


@end
