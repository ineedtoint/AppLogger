//
//  Logging.swift
//  AppLogger
//
//  Created by Yeonwoo Lee on 10/3/25.
//

import Foundation

/// 로깅 시스템을 위한 프로토콜
/// 다양한 로깅 구현체가 채택할 수 있는 공통 인터페이스
public protocol Logging: Sendable {
    /// 디버그 수준의 로그 메시지 기록
    /// - Parameters:
    ///   - message: 기록할 메시지
    ///   - file: 호출 파일명 (기본값: 현재 파일)
    ///   - function: 호출 함수명 (기본값: 현재 함수)
    ///   - line: 호출 라인번호 (기본값: 현재 라인)
    static func debug(_ message: String, file: String, function: String, line: Int)
    
    /// 정보 수준의 로그 메시지 기록
    /// - Parameters:
    ///   - message: 기록할 메시지
    ///   - file: 호출 파일명 (기본값: 현재 파일)
    ///   - function: 호출 함수명 (기본값: 현재 함수)
    ///   - line: 호출 라인번호 (기본값: 현재 라인)
    static func info(_ message: String, file: String, function: String, line: Int)
    
    /// 성공 수준의 로그 메시지 기록
    /// - Parameters:
    ///   - message: 기록할 메시지
    ///   - file: 호출 파일명 (기본값: 현재 파일)
    ///   - function: 호출 함수명 (기본값: 현재 함수)
    ///   - line: 호출 라인번호 (기본값: 현재 라인)
    static func success(_ message: String, file: String, function: String, line: Int)
    
    /// 경고 수준의 로그 메시지 기록
    /// - Parameters:
    ///   - message: 기록할 메시지
    ///   - file: 호출 파일명 (기본값: 현재 파일)
    ///   - function: 호출 함수명 (기본값: 현재 함수)
    ///   - line: 호출 라인번호 (기본값: 현재 라인)
    static func warning(_ message: String, file: String, function: String, line: Int)
    
    /// 오류 수준의 로그 메시지 기록
    /// - Parameters:
    ///   - message: 기록할 메시지
    ///   - file: 호출 파일명 (기본값: 현재 파일)
    ///   - function: 호출 함수명 (기본값: 현재 함수)
    ///   - line: 호출 라인번호 (기본값: 현재 라인)
    static func error(_ message: String, file: String, function: String, line: Int)
    
    // 참고: 프로토콜 자체에는 #file 등의 기본값을 직접 넣기보다,
        // 각 메소드의 파라미터로 정의하는 것이 일반적입니다.
        // 실제 구현체(conforming type)에서 기본값을 제공하게 됩니다.
}
