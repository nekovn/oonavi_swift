//
//  ErrorLogger.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import Foundation

final class ErrorLogger {
    static let shared = ErrorLogger()
    private init() {}

    private var logFileURL: URL? {
        guard let path = Bundle.main.object(forInfoDictionaryKey: "LOG_FILE_PATH") as? String else {
            return nil
        }
        return URL(fileURLWithPath: path)
    }

    func log(_ message: String) {
        guard let url = logFileURL else { return }
        
        let tokyoFormatter = DateFormatter()
        tokyoFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss Z"
        tokyoFormatter.timeZone = TimeZone(identifier: "Asia/Tokyo")
        let timestamp = tokyoFormatter.string(from: Date())
        
        let logMessage = "[\(timestamp)] \(message)\n"

        do {
            // 存在しない場合
            if !FileManager.default.fileExists(atPath: url.path) {
                try "".write(to: url, atomically: true, encoding: .utf8)
            }

            // 最後にログを追加する
            let fileHandle = try FileHandle(forUpdating: url)
            defer { fileHandle.closeFile() }

            fileHandle.seekToEndOfFile()
            if let data = logMessage.data(using: .utf8) {
                fileHandle.write(data)
            }
        } catch {
            print("ErrorLogger failed: \(error)")
        }
    }
}
