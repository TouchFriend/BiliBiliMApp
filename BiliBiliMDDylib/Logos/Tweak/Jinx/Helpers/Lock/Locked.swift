//
//  Locked.swift
//  TestProduct
//
//  Created by touchWorld on 2026/2/6.
//

import Foundation

/// 线程安全包装器
public final class Locked<Value> {
    
    private let lock = UnfairLock()
    private var value: Value
    
    public init(_ value: Value) {
        self.value = value
    }
    
    /// 同步读取或转换包含的值。
    /// - Parameter closure: 执行的闭包
    /// - Returns: 传递闭包的返回值
    public func read<T>(_ closure: (Value) throws -> T) rethrows -> T {
        try lock.withLock {
            try closure(value)
        }
    }
    
    /// 同步修改受保护的值。
    /// - Parameter closure: 执行的闭包
    /// - Returns: 传递闭包的返回值
    @discardableResult
    public func write<T>(_ closure: (inout Value) throws -> T) rethrows -> T {
        try lock.withLock {
            try closure(&value)
        }
    }
    
    /// 同步修改受保护的值。
    /// - Parameter value: 要更新的值
    public func write(_ value: Value) {
        write { $0 = value }
    }
}

extension Locked: Equatable where Value: Equatable {

    public static func == (lhs: Locked<Value>, rhs: Locked<Value>) -> Bool {
        let left = lhs.read({ $0 })
        let right = rhs.read({ $0 })
        return left == right
    }
    
}

extension Locked: Hashable where Value: Hashable {
    
    public func hash(into hasher: inout Hasher) {
        read { hasher.combine($0) }
    }
}
