//
//  UnfairLock.swift
//  TestProduct
//
//  Created by touchWorld on 2026/2/5.
//

import Foundation
import os.lock

/// 不公平锁
public final class UnfairLock: Lock {
    
    private var _lock = os_unfair_lock()
    
    public init() {
        
    }
    
    /// 加锁
    public func lock() {
        os_unfair_lock_lock(&_lock)
    }
    
    /// 解锁
    public func unlock() {
        os_unfair_lock_unlock(&_lock)
    }
}
