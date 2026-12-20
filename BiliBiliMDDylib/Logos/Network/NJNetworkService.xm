// 网络层

#import <UIKit/UIKit.h>
#import "NJApiDataManger.h"
#import "NJCommonDefine.h"
#import "NSURL+NJPath.h"
#import "BFCAccountHTTPCookie.h"
#import "BFCApiOptions.h"
#import "BFCApiModelDescription.h"

typedef void (^NJRequestCompletionHandler)(NSData *, NSURLResponse *, NSError *);

@protocol BFCApiMetrics <NSObject>

@end


%group App

/****************** URLSession ******************/

// 发送请求的最上层的类
%hook BFCApiRequest

- (void)requestAsync {
    %orig;
}

- (void)requestSync {
    %orig;
}

%end

// 发送请求的 NSOperation
%hook BFCApiRequestOperation

- (id)init {
    return %orig;
}

- (id)bfcRequest:(NSURLRequest *)request taskType:(unsigned long long)type completionHandler:(void (^)(NSData *data, NSURLResponse *response, NSError *error, id<BFCApiMetrics> metrics))handler {
    return %orig(request, type, handler);
}

%end

@interface BFCRequest : NSObject

// 创建hook完成闭包
- (NJRequestCompletionHandler )nj_createHookCompletionHandler:(NJRequestCompletionHandler)completionHandler;

@end

%hook BFCRequest

// 8.76.0及以下版本，拥有此方法
- (id)initWithRequest:(NSURLRequest *)request
             taskType:(unsigned long long)type
             priority:(long long)priority
      progressHandler:(void (^)(long long param1, long long param2, long long param3))progressHandler
       metricsHandler:(void (^)(id<BFCApiMetrics> metrics))metricsHandler
    completionHandler:(void (^)(NSData *data, NSURLResponse *response, NSError *error))completionHandler {
        NJRequestCompletionHandler hookCompletionHandler = [self nj_createHookCompletionHandler:completionHandler];
        return %orig(request,
                     type,
                     priority,
                     progressHandler,
                     metricsHandler,
                     hookCompletionHandler);
        
}

// 8.76.0以上版本，拥有此方法
- (id)initWithRequest:(NSURLRequest *)request
             taskType:(unsigned long long)type
      progressHandler:(void (^)(long long param1, long long param2, long long param3))progressHandler
       metricsHandler:(void (^)(id<BFCApiMetrics> metrics))metricsHandler
    completionHandler:(void (^)(NSData *data, NSURLResponse *response, NSError *error))completionHandler {
        NJRequestCompletionHandler hookCompletionHandler = [self nj_createHookCompletionHandler:completionHandler];
        return %orig(request,
                     type,
                     progressHandler,
                     metricsHandler,
                     hookCompletionHandler);
        
}

// 创建hook完成闭包
%new
- (NJRequestCompletionHandler )nj_createHookCompletionHandler:(NJRequestCompletionHandler)completionHandler {
    void (^hookCompletionHandler)(NSData *, NSURLResponse *, NSError *) = ^(NSData *data, NSURLResponse *response, NSError *error) {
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
                        NSLog(@"%@1:url:%@ \n%@", nj_logPrefix, urlStr, jsonString);
                    }
                }
            }

            if (error) {
                NSLog(@"%@1:url:%@ error:%@", nj_logPrefix, urlStr, error);
            }
        }
         */
        if (completionHandler) {
            data = [[NJApiDataManger sharedInstance] handleWithData:data
                                                           response:response
                                                              error:error];
            completionHandler(data,
                              response,
                              error);
        }
    };
    return hookCompletionHandler;
}



%end

/// Swift的网络请求
%hook BFCHttpTask

- (id)onCompletion:(void (^)(NSData *, NSURLResponse *, NSError *))completion {
    void (^newCompletion)(NSData *, NSURLResponse *, NSError *) =
    ^(NSData *data, NSURLResponse *response, NSError *error) {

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
                        NSLog(@"dddd%@2:url:%@ \n%@", nj_logPrefix, urlStr, jsonString);
                    }
                }
            }

            if (error) {
                NSLog(@"%@2:url:%@ error:%@", nj_logPrefix, urlStr, error);
            }
        }
         */
        if (completion) {
            data = [[NJApiDataManger sharedInstance] handleWithData:data
                                                           response:response
                                                              error:error];
            completion(data,
                              response,
                              error);
        }
         
    };
    id ret = %orig(newCompletion);
    return ret;
}

%end

%hook BFCApiOptions

- (NSString *)description {
    NSMutableString *desc = [NSMutableString string];
    
    [desc appendFormat:@"<%@: %p>\n", NSStringFromClass([self class]), self];
    
    [desc appendFormat:@"baseUrl: %@\n", self.baseUrl];
    [desc appendFormat:@"localPath: %@\n", self.localPath];
    [desc appendFormat:@"localData: %@\n", self.localData];
    [desc appendFormat:@"modelDescriptions: %@\n", self.modelDescriptions];
    [desc appendFormat:@"params: %@\n", self.params];
    [desc appendFormat:@"extraHTTPHeader: %@\n", self.extraHTTPHeader];
    
    [desc appendFormat:@"requestMethod: %llu\n", self.requestMethod];
    [desc appendFormat:@"signType: %llu\n", self.signType];
    [desc appendFormat:@"taskType: %llu\n", self.taskType];
    [desc appendFormat:@"timeoutInterval: %f\n", self.timeoutInterval];
    [desc appendFormat:@"cacheValidLife: %f\n", self.cacheValidLife];
    
    [desc appendFormat:@"ignoreCache: %@\n", self.ignoreCache ? @"YES" : @"NO"];
    [desc appendFormat:@"enableHttpCache: %@\n", self.enableHttpCache ? @"YES" : @"NO"];
    [desc appendFormat:@"disableDefaultErrorMessage: %@\n", self.disableDefaultErrorMessage ? @"YES" : @"NO"];
    [desc appendFormat:@"enableDeviceNameParam: %@\n", self.enableDeviceNameParam ? @"YES" : @"NO"];
    [desc appendFormat:@"ignoreCodeNonZero: %@\n", self.ignoreCodeNonZero ? @"YES" : @"NO"];
    
    [desc appendFormat:@"apiKeySecretType: %llu\n", self.apiKeySecretType];
    [desc appendFormat:@"taskDescription: %@\n", self.taskDescription];
    
    return desc;
}

%end

%hook BFCAccountHTTPCookie

- (NSString *)description {
    NSString *orig = %orig;
    NSString *ret = [orig stringByAppendingFormat:@"name:%@,value:%@,httpOnly:%@", self.name, self.value, @(self.httpOnly)];
    return ret;
}

%end

%hook BFCApiModelDescription

- (NSString *)description {
    NSString *orig = %orig;
    NSString *ret = [orig stringByAppendingFormat:@"keyPath:%@,isArray:%@,mappingClass:%@,isOptional:%@", self.keyPath, @(self.isArray), self.mappingClass, @(self.isOptional)];
    return ret;
}

%end

/****************** URLSession ******************/

/****************** grpc ******************/
/*
%hook BFCMossServiceWrapper

+ (void)handleRpcRequestWithRequest:(id)request responseClass:(Class)_class service:(id)service serviceName:(id)name handler:(void (^)(id reply, NSError *error))handler {
    void (^hookCompletionHandler)(id, NSError *) = ^(id reply, NSError *error) {
//        NSLog(@"%@:%@-%p-%s-reply:%@", nj_logPrefix, NSStringFromClass([(id)self class]), self, __FUNCTION__, reply);
        if (handler) {
            handler(reply, error);
        }
    };
    %orig(request, _class, service, name, hookCompletionHandler);
}

%end
 */

/****************** grpc ******************/

%end

%ctor {
    if (NJ_MASTER_SWITCH_VALUE) {
        %init(App, BFCHttpTask = objc_getClass("_TtC13BFCHttpModule11BFCHttpTask"));
    }
}
