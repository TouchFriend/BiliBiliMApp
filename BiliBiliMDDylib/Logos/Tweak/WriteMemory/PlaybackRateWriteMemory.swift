//
//  PlaybackRateWriteMemory.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/7.
//

import Foundation

/// 播放速度写入内存
public protocol PlaybackRateWriteMemory: WriteMemory {
    
}

public extension PlaybackRateWriteMemory {
    
    private var executableName: String? {
        Bundle.main.infoDictionary?["CFBundleExecutable"] as? String
    }
    
    /// 当前版本的内存地址
    var address: UInt? {
        guard let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String else { return nil }
        return addresses[appVersion]
    }
    
    /// 开始hook
    /// - Returns: hook结果。true: hook成功，false: hook失败
    @discardableResult
    func start() -> Bool {
        guard let address else {
            return false
        }
        guard let executableName else {
            return false
        }
        // 如果为空，就是应用模块
        let targetImage = image != nil ? image! : executableName

        guard let slide = SlideManager.shared.slide(for: targetImage) else {
            return false
        }
        let memoryAddress = address + UInt(slide)
        guard memoryAddress > 0 else {
            return false
        }
        
        return PlaybackRateWriteMemoryTool.writeRateToAddress(memoryAddress)
    }
}
