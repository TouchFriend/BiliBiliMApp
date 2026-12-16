//
//  FieldTool.swift
//  TestProduct
//
//  Created by touchWorld on 2026/11/30.
//

import Foundation
@_spi(Reflection) import ReflectionMirror

private extension _EachFieldOptions {

    static var safeClassType: _EachFieldOptions {
        _EachFieldOptions(rawValue: 1 << 0)
    }

    static var safeIgnoreUnknown: _EachFieldOptions {
        _EachFieldOptions(rawValue: 1 << 1)
    }
}

public final class FieldTool {
    
    /// 读取字段值
    /// - Parameters:
    ///   - subject: 实例
    ///   - fieldName: 字段名称
    /// - Returns: 字段值
    public static func readField(subject: Any, fieldName: String) -> Any? {
        let mirror = Mirror(reflecting: subject)

        for child in mirror.children {
            if child.label == fieldName {
                return child.value
            }
        }

        return nil
    }
    
    @discardableResult
    public static func modifyClassField<FieldType>(pointer: UnsafeRawPointer,
                                                   fieldName: String,
                                                   newValue: FieldType) -> Bool {
        let object = Unmanaged<AnyObject>
            .fromOpaque(UnsafeMutableRawPointer(mutating: pointer))
            .takeUnretainedValue()
        return modifyField(object: object,
                    fieldName: fieldName,
                    newValue: newValue)
    }
    
    @discardableResult
    public static func modifyField<FieldType>(object: AnyObject,
                                       fieldName: String,
                                       newValue: FieldType) -> Bool {

        guard let offset = findFieldOffset(
            object: object,
            fieldName: fieldName
        ) else {
            return false
        }

        let pointer = Unmanaged
            .passUnretained(object)
            .toOpaque()

        let valuePointer = pointer
            .advanced(by: offset)
            .assumingMemoryBound(to: FieldType.self)

        valuePointer.pointee = newValue

        return true
    }
    
    public static func findFieldOffset(object: AnyObject,
                                       fieldName: String) -> Int? {

        let type: any AnyObject.Type = Swift.type(of: object)

        var result: Int?

        _forEachField(of: type, options: .safeClassType) {
            name, offset, fieldType, isVar in

            let name = String(cString: name)

            if name == fieldName {
                result = offset
                return false
            }

            return true
        }

        return result
    }
    
    static func printClassField(pointer: UnsafeRawPointer) {
        
        let object = Unmanaged<AnyObject>
            .fromOpaque(UnsafeMutableRawPointer(mutating: pointer))
            .takeUnretainedValue()
        printField(subject: object)
    }
    
    public static func printField(subject: Any) {
        var lines: [String] = []

        func address(of object: Any) -> String {
            let object = object as AnyObject
            return String(describing: Unmanaged.passUnretained(object).toOpaque())
        }

        func collect(_ value: Any, name: String, indent: Int = 0) {
            let mirror = Mirror(reflecting: value)
            let prefix = String(repeating: "    ", count: indent)

            var header = "\(prefix)\(name)"

            if mirror.displayStyle == .class {
                header += ": \(address(of: value))"
            } else {
                header += ": \(String(describing: type(of: value)))"
            }

            // 没有子属性，直接输出值
            guard !mirror.children.isEmpty else {
                lines.append("\(header) = \(value)")
                return
            }

            lines.append(header + " {")

            for (index, child) in mirror.children.enumerated() {
                let label = child.label ?? "[\(index)]"
                collect(
                    child.value,
                    name: label,
                    indent: indent + 1
                )
            }

            lines.append("\(prefix)}")
        }

        collect(subject, name: String(describing: type(of: subject)))

        DLog("<\n\(lines.joined(separator: "\n"))\n>")
    }

}

    
