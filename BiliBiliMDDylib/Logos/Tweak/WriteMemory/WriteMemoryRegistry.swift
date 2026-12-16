//
//  WriteMemoryRegistry.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/7.
//

import Foundation

import Foundation

/// Hook注册表
public final class WriteMemoryRegistry {
    
    /// 注册的类型
    public static let types: [any WriteMemory.Type] = [
        LandscapeVideoHalfScreenPlaybackRateWriteMemory.self,    // [横屏视频-半屏播放]的播放速度
        VerticalVideoFullScreenPlaybackVerticalModePlaybackRateWriteMemory.self,    // [竖屏视频-全屏播放-用竖屏模式播放]的播放速度
    ]

    private init() {}
}
