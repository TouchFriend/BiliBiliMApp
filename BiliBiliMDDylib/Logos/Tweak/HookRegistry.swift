//
//  HookRegistry.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/9/10.
//

import Foundation

/// Hook注册表
public final class HookRegistry {
    
    /// 注册的类型
    public static let types: [any Hookable.Type] = [
        GetMaxPlaybackRateHook.self,    // 获取最大播放速度
        LandscapeVideoFullScreenPlaybackRateModelArrHook.self,  // [横屏视频-全屏播放]的播放速度数组
    ]

    private init() {}
}
