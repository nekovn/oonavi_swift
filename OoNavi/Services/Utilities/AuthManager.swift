//
//  AuthManager.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import Foundation

final class AuthManager {
    
    // インスタンス共有
    static let shared = AuthManager()
    
    // インスタンス作成防止
    private init() {}
    
    // トークン保存
    private var _token: String?
    private var _tokenExpiration: Date?
    
    // Token Getter/Setter
    var token: String? {
        get {
            if _token == nil {
                _token = UserDefaults.standard.string(forKey: "userToken")
            }
            return _token
        }
        set {
            _token = newValue
            if let newValue = newValue {
                UserDefaults.standard.set(newValue, forKey: "userToken")
            } else {
                UserDefaults.standard.removeObject(forKey: "userToken")
            }
        }
    }
    
    // Token Expiration Getter/Setter
    var tokenExpiration: Date? {
        get {
            if _tokenExpiration == nil,
               let timeInterval = UserDefaults.standard.object(forKey: "tokenExpiration") as? TimeInterval {
                _tokenExpiration = Date(timeIntervalSince1970: timeInterval)
            }
            return _tokenExpiration
        }
        set {
            _tokenExpiration = newValue
            if let newValue = newValue {
                UserDefaults.standard.set(newValue.timeIntervalSince1970, forKey: "tokenExpiration")
            } else {
                UserDefaults.standard.removeObject(forKey: "tokenExpiration")
            }
        }
    }
    
    // Check Token Validity
    var isTokenValid: Bool {
        guard let token = token, !token.isEmpty,
              let expiration = tokenExpiration else { return false }
        
        return expiration > Date()
    }
    
    // Clear Token (Logout)
    func clearToken() {
        _token = nil
        _tokenExpiration = nil
        UserDefaults.standard.removeObject(forKey: "userToken")
        UserDefaults.standard.removeObject(forKey: "tokenExpiration")
    }
    
    // Save Token with expires_in from server
    func saveToken(_ token: String, expiresIn: Int) {
        self.token = token
        self.tokenExpiration = Date().addingTimeInterval(TimeInterval(expiresIn))
    }
}
