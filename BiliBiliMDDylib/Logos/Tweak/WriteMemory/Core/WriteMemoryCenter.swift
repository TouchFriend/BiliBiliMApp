//
//  WriteMemoryCenter.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/7.
//

import Foundation

/// hook中心
public final class WriteMemoryCenter: @unchecked Sendable {
    
    public static let shared = WriteMemoryCenter()
    
    /// 注册过的项目
    private var items = SafeDictionary<ObjectIdentifier, any WriteMemory>()
    
    private init() {
        
    }
    
    /// 批量注册并执行 Hook
    /// - Parameter types: Hook 类型
    public func register(_ types: [any WriteMemory.Type]) {
        types.forEach { type in
            register(type)
        }
    }
    
    /// 注册并执行 Hook
    /// - Parameter type: Hook 类型
    public func register<T: WriteMemory>(_ type: T.Type) {
        let key = key(type)

        let value: T? = items.write { items in
            guard items[key] == nil else {
                let message = "重复注册：\(type)"
                assertionFailure(message)
                DLog(message)
                return nil
            }

            let value = type.init()
            items[key] = value
            return value
        }

        guard let value else {
            return
        }

        let result = value.start()

        DLog("\(type) write memory: \(result)")
    }
    
    /// 获取已注册的 Hook
    /// - Parameter type: Hook 类型
    /// - Returns: Hook 实例
    public func item<T: WriteMemory>(for type: T.Type) -> T? {
        let key = key(type)
        return items[key] as? T
    }
    
    /// 获取注册key
    /// - Parameter type: 类型
    /// - Returns: 注册key
    private func key<T: WriteMemory>(_ type: T.Type) -> ObjectIdentifier {
        ObjectIdentifier(type)
    }
    
}
