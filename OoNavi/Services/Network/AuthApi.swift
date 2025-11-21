//
//  AuthApi.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import Foundation

struct AuthApi {
    static func login(userName: String, password: String) async throws -> ResponseData<CodableValue> {
        let params = [
            "user_name": userName,
            "password": password
        ]
        
        AuthManager.shared.clearToken()
        
        let data = try await ApiCall.post(path: "/api/member/login", parameters: params)
        
        let decoded = try JSONDecoder().decode(ResponseData<CodableValue>.self, from: data)
        
        return decoded
    }
    
    static func getInfo() async throws -> ResponseData<CodableValue> {
        print("/api/member/info")
        let data = try await ApiCall.get(path: "/api/member/info")
        let decoded = try JSONDecoder().decode(ResponseData<CodableValue>.self, from: data)
        
        return decoded
    }
}
