//
//  SafeDictionary.swift
//  TestProduct
//
//  Created by touchWorld on 2026/2/23.
//

import Foundation

/// 线程安全字典
public final class SafeDictionary<Key: Hashable, Value> {
    
    private var storage: [Key: Value]
    private let lock: Lock
    
    // MARK: - Init
    public init(_ dictionary: [Key: Value] = [:],
                lock: Lock = UnfairLock()) {
        self.storage = dictionary
        self.lock = lock
    }
    
    public convenience init() {
        self.init([:])
    }
}

// MARK: - 下标
public extension SafeDictionary {
    
    subscript(key: Key) -> Value? {
        get {
            lock.withLock {
                storage[key]
            }
        }
        set {
            lock.withLock {
                storage[key] = newValue
            }
        }
    }
}

public extension SafeDictionary {
    
    var count: Int {
        lock.withLock { storage.count }
    }
    
    var isEmpty: Bool {
        lock.withLock { storage.isEmpty }
    }
    
    var keys: [Key] {
        lock.withLock { Array(storage.keys) }
    }
    
    var values: [Value] {
        lock.withLock { Array(storage.values) }
    }
}

public extension SafeDictionary {
    
    @discardableResult
    func updateValue(_ value: Value, forKey key: Key) -> Value? {
        lock.withLock {
            storage.updateValue(value, forKey: key)
        }
    }
    
    @discardableResult
    func removeValue(forKey key: Key) -> Value? {
        lock.withLock {
            storage.removeValue(forKey: key)
        }
    }
    
    func removeAll(keepingCapacity keepCapacity: Bool = false) {
        lock.withLock {
            storage.removeAll(keepingCapacity: keepCapacity)
        }
    }
    
    func contains(where predicate: (Key, Value) throws -> Bool) rethrows -> Bool {
        try lock.withLock {
            try storage.contains(where: predicate)
        }
    }
}

public extension SafeDictionary {
    
    /// 返回一个线程安全快照
    func snapshot() -> [Key: Value] {
        lock.withLock {
            storage
        }
    }
}

extension SafeDictionary: ExpressibleByDictionaryLiteral {
    
    public convenience init(dictionaryLiteral elements: (Key, Value)...) {
        self.init(Dictionary(uniqueKeysWithValues: elements))
    }
}

extension SafeDictionary: Sequence {
    
    public func makeIterator() -> Dictionary<Key, Value>.Iterator {
        snapshot().makeIterator()
    }
}

public extension SafeDictionary {
    
    func merge(
        _ other: [Key: Value],
        uniquingKeysWith combine: (Value, Value) throws -> Value
    ) rethrows {
        try lock.withLock {
            try storage.merge(other, uniquingKeysWith: combine)
        }
    }
}

public extension SafeDictionary {
    
    func mapValues<T>(_ transform: (Value) throws -> T) rethrows -> [Key: T] {
        try lock.withLock {
            try storage.mapValues(transform)
        }
    }
    
    func filter(
        _ isIncluded: (Key, Value) throws -> Bool
    ) rethrows -> [Key: Value] {
        try lock.withLock {
            try storage.filter(isIncluded)
        }
    }
}


// MARK: - Read / Write
public extension SafeDictionary {
    
    func read<T>(
        _ closure: ([Key: Value]) throws -> T
    ) rethrows -> T {
        try lock.withLock {
            try closure(storage)
        }
    }

    @discardableResult
    func write<T>(
        _ closure: (inout [Key: Value]) throws -> T
    ) rethrows -> T {
        try lock.withLock {
            try closure(&storage)
        }
    }

    func write(_ value: [Key: Value]) {
        write {
            $0 = value
        }
    }
}
