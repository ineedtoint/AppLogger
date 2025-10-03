//
//  Log.swift
//  AppLogger
//
//  Created by Yeonwoo Lee on 10/3/25.
//

import Foundation

// 앱에서 쉽게 쓰는 진입점 (퍼사드(Facade) 패턴)
/// 앱 전체에서 로깅을 사용하기 위한 간결한 퍼사드(Facade)
///
/// 실제 로그를 처리하는 '백엔드'를 교체할 수 있는 구조로 설계
/// 테스트하거나 다른 로깅 시스템으로 쉽게 전환할 수 있음
///
/// **사용 예시:**
/// ```
/// Log.debug("사용자 정보를 불러왔습니다.")
/// Log.error("네트워크 연결에 실패했습니다.")
/// ```
public enum Log {
    
    /// 실제 로깅 동작을 수행할 타입을 지정합니다.
    /// 기본적으로 `Logger`를 사용하며, 필요에 따라 다른 타입(예: OSLogLogger)으로 교체할 수 있습니다.
    public static let backend: Logging.Type = Logger.self
    
    /// 디버그 수준의 로그 메시지를 기록합니다.
    public static func debug(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        backend.debug(message, file: file, function: function, line: line)
    }
    
    /// 정보 수준의 로그 메시지를 기록합니다.
    public static func info(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        backend.info(message, file: file, function: function, line: line)
    }
    
    /// 성공 수준의 로그 메시지를 기록합니다.
    public static func success(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        backend.success(message, file: file, function: function, line: line)
    }
    
    /// 경고 수준의 로그 메시지를 기록합니다.
    public static func warning(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        backend.warning(message, file: file, function: function, line: line)
    }
    
    /// 오류 수준의 로그 메시지를 기록합니다.
    public static func error(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        backend.error(message, file: file, function: function, line: line)
    }
}
