//
//  Lock.swift
//  TestProduct
//
//  Created by touchWorld on 2026/2/5.
//

import Foundation

public protocol Lock {
    
    /// 加锁：尝试获取锁，阻塞线程执行直到获取到锁。
    func lock()
    
    /// 解锁：释放之前获取的锁。
    func unlock()
}

extension Lock {
    
    /// 执行一个在获取锁的同时返回值的闭包。
    /// - Parameter closure: 要运行的闭包
    /// - Returns: 闭包生成的值。
    public func withLock<T>(_ closure: () throws -> T) rethrows -> T {
        lock()
        defer {
            unlock()
        }
        return try closure()
    }
    
}

public protocol TryTimedLock: Lock {
    
    /// 尝试获取锁并立即返回一个布尔值，表示尝试是否成功。
    /// - Returns: 如果获得锁，则为真，否则为假。
    func `try`() -> Bool
    
    /// 尝试在给定时间之前获取锁，并返回一个布尔值，表示尝试是否成功。
    /// - Parameter limit: 尝试获取锁的时间限制。
    /// - Returns: 如果锁是在限制前获取的，则为真，否则为假。
    func lock(before limit: Date) -> Bool
}

extension TryTimedLock {
    
    /// 尝试获取锁并立即返回一个布尔值，表示尝试是否成功。
    /// - Parameter closure: 要运行的闭包
    /// - Returns: 加锁失败返回nil；加锁成功，返回闭包生成的值。
    public func withTryLock<T>(_ closure: () throws -> T) rethrows -> T? {
        guard self.try() else {
            return nil
        }
        defer {
            unlock()
        }
        return try closure()
    }
    
    /// 尝试在给定时间之前获取锁，并返回一个布尔值，表示尝试是否成功。
    /// - Parameters:
    ///   - timeout: 尝试获取锁的时间限制。
    ///   - closure: 要运行的闭包
    /// - Returns: 加锁失败返回nil；加锁成功，返回闭包生成的值。
    public func withLock<T>(before timeout: TimeInterval,
                            _ closure: () throws -> T) rethrows -> T? {
        let deadline = Date().addingTimeInterval(timeout)
        guard lock(before: deadline) else {
            return nil
        }
        defer {
            unlock()
        }
        return try closure()
    }
}

extension NSLock: TryTimedLock {}
extension NSRecursiveLock: TryTimedLock {}
