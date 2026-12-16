//
//  WriteMemory.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/7.
//

import Foundation

/// 写入内存协议
public protocol WriteMemory {
    
    /// 需要写入内存的app版本对应的内存地址，比如["1.0": 0x0000000100004084]
    var addresses: [String: UInt] { get }
    /// 模块。如果为空，就是应用模块
    var image: String? { get }
    
    /// 开始写入
    /// - Returns: 写入成功返回 true，否则返回 false
    @discardableResult
    func start() -> Bool
    
    init()
}


