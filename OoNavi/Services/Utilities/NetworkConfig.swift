//
//  NetworkConfig.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import Foundation

struct NetworkConfig {
    
    // Base URL
    static let baseURL = EnvConfig.baseUrl
    
    // タイムアウト
    static let timeOut = EnvConfig.timeOut
    
    // ヘッダー
    static var defaultHeaders: [String: String] {
        var headers = [
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]
        
        if let token = AuthManager.shared.token {
            headers["Authorization"] = "Bearer \(token)"
        }
        
        return headers
    }
    
    static func makeRequest(
        path: String,
        method: HTTPMethod = .get,
        parameters: [String: Any]? = nil
    ) throws -> URLRequest {
        
        guard let url = URL(string: path, relativeTo: baseURL) else {
            throw NetworkError.invalidURL
        }
        
        // リクエスト設定
        var request = URLRequest(url: url, timeoutInterval: timeOut)
        request.httpMethod = method.rawValue
        
        
        // ヘッダー設定
        defaultHeaders.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        // パラメータ設定
        if let params = parameters {
            switch method {
            case .get:
                var components = URLComponents(url: url, resolvingAgainstBaseURL: true)
                components?.queryItems = params.map { URLQueryItem(name: $0.key, value: "\($0.value)") }
                
                if let finalURL = components?.url {
                    request.url = finalURL
                }
                
            case .post:
                request.httpBody = try JSONSerialization.data(withJSONObject: params)
            }
        }
        
        return request
    }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}
    
enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingFailed
}
