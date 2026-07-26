//
//  Logger.swift
//  PersonalFinance
//
//  Created by Yeonwoo Lee on 2/28/25.
//

// 디버그 로그 형식: [로그레벨] [파일명:줄번호] 함수명 - 메시지
// 매개변수 레이블 생략자 _ 는 매개변수 레이블을 생략하는 역할을 한다.


import SwiftUI

struct Logger: Logging {
    static func debug(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
#if DEBUG || SANDBOX
        let fileName = (file as NSString).lastPathComponent
        print("🔍 [DEBUG] [\(fileName):\(line)] \(function) - \(message)")
#endif
    }

    static func info(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
#if DEBUG || SANDBOX
        let fileName = (file as NSString).lastPathComponent
        print("ℹ️ [INFO] [\(fileName):\(line)] \(function) - \(message)")
#endif
    }
    
    static func success(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
#if DEBUG || SANDBOX
        let fileName = (file as NSString).lastPathComponent
        print("✅ [SUCCESS] [\(fileName):\(line)] \(function) - \(message)")
#endif
    }


    static func warning(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
#if DEBUG || SANDBOX
        let fileName = (file as NSString).lastPathComponent
        print("⚠️ [WARNING] [\(fileName):\(line)] \(function) - \(message)")
#endif
    }

    static func error(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
#if DEBUG || SANDBOX
        let fileName = (file as NSString).lastPathComponent
        print("❌ [ERROR] [\(fileName):\(line)] \(function) - \(message)")
#endif
    }
}
