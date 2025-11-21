//
//  Environment.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import Foundation

final class EnvConfig {
    // インスタンス共有
    static let shared = EnvConfig()
    
    // インスタンス作成防止
    private init() {}
    
    static let appName = Bundle.main.object(forInfoDictionaryKey: "APP_NAME") as! String
    static let baseUrl = URL(string: Bundle.main.object(forInfoDictionaryKey: "BASE_URL") as! String)!
    static let registerUrl = URL(string: Bundle.main.object(forInfoDictionaryKey: "MEMBER_REGISTER_URL") as! String)!
    static let loginUrl = URL(string: Bundle.main.object(forInfoDictionaryKey: "MEMBER_LOGIN_URL") as! String)!
    static let timeOut = (Bundle.main.object(forInfoDictionaryKey: "TIMEOUT") as! NSString).doubleValue
}
