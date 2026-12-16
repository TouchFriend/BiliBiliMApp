//
//  PlaybackRateWriteMemoryTool.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/7.
//

import Foundation

/// 播放速度内存写入工具
final class PlaybackRateWriteMemoryTool {

    /// 播放速度目标固定数据块大小
    private static let rateBlockSize = 16

    /// 最后一个字节的标识基数
    private static let lengthMarker: UInt8 = 0xE0

    // MARK: - Public Methods

    /// 将所有播放速度写入内存地址
    ///
    /// - Parameter baseAddress: 起始内存地址
    /// - Returns: 全部写入成功返回 true，否则返回 false
    @discardableResult
    static func writeRateToAddress(_ baseAddress: UInt) -> Bool {

        guard baseAddress > 0 else {
            return false
        }

        let playbackRates = ChangePlaybackRateTool.newPlaybackRates()

        for (index, rate) in playbackRates.enumerated() {

            let offset = index * rateBlockSize

            let (address, overflow) = baseAddress.addingReportingOverflow(
                UInt(offset)
            )

            guard !overflow else {
                return false
            }

            guard writeRateStringToAddress(address, str: rate) else {
                return false
            }
        }

        return true
    }

    /// 将播放速度字符串写入指定内存地址
    ///
    /// - Parameters:
    ///   - address: 目标内存地址
    ///   - string: 播放速度字符串，例如 "1.0"
    /// - Returns: 写入成功返回 true，否则返回 false
    @discardableResult
    static func writeRateStringToAddress(
        _ address: UInt,
        str string: String
    ) -> Bool {

        guard address > 0 else {
            return false
        }

        let utf8Bytes = Array(string.utf8)
        let length = min(utf8Bytes.count, rateBlockSize - 1)

        var block = [UInt8](
            repeating: 0,
            count: rateBlockSize
        )

        if length > 0 {
            block.replaceSubrange(
                0..<length,
                with: utf8Bytes.prefix(length)
            )
        }

        block[rateBlockSize - 1] = lengthMarker + UInt8(length)

        guard let pointer = UnsafeMutableRawPointer(
            bitPattern: address
        ) else {
            return false
        }

        block.withUnsafeBytes { buffer in
            guard let source = buffer.baseAddress else {
                return
            }

            pointer.copyMemory(
                from: source,
                byteCount: rateBlockSize
            )
        }

        return true
    }
}


