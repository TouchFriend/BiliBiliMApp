//
//  Log.swift
//  TestProduct
//
//  Created by touchWorld on 2025/2/7.
//

import Foundation
import OSLog

private let category = nj_logPrefix

@available(iOS 14.0, *)
private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Unknown",
                            category: category)

public func DLog(_ format: String,
                 _ args: any CVarArg...,
                 file: String = #file,
                 line: Int = #line,
                 column: Int = #column) {
    let message = String(format: format, args)
    DLog(message, file: file, line: line, column: column)
}

public func DLog(_ message: String,
                 file: String = #file,
                 line: Int = #line,
                 column: Int = #column) {
    let fileName = file.components(separatedBy: "/").last ?? ""
    if #available(iOS 14.0, *) {
        logger.info(
            "\(fileName, privacy: .public):\(line):\(column): \(message, privacy: .public)"
        )
    } else {
        // Fallback on earlier versions
        NSLog("[\(category)] \(fileName):\(line):\(column): \(message)")
    }
}
