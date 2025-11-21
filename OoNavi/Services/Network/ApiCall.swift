//
//  ServiceCall.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import Foundation

final class ApiCall {
    
    private init() {}
    
    // Async/Await request
    static func request(
        path: String,
        method: HTTPMethod = .get,
        parameters: [String: Any]? = nil,
        isFormData: Bool = false
    ) async throws -> Data {
        let request: URLRequest
        
        do {
            request = try NetworkConfig.makeRequest(path: path, method: method, parameters: parameters)
        } catch {
            throw error
        }
        
        var finalRequest = request
        
        if isFormData, let params = parameters {
            finalRequest.httpBody = createFormDataBody(params: params)
            finalRequest.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        }
        
        let (data, response) = try await URLSession.shared.data(for: finalRequest)
   
        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            
            if let responseBody = String(data: data, encoding: .utf8) {
                ErrorLogger.shared.log("Response body: \(responseBody)")
            }
            
            throw NetworkError.invalidResponse
        }
        
        return data
    }
    
    // Async POST
    static func post(
        path: String,
        parameters: [String: Any]? = nil,
        isFormData: Bool = false
    ) async throws -> Data {
        return try await request(path: path, method: .post, parameters: parameters, isFormData: isFormData)
    }
    
    // Async GET
    static func get(
        path: String,
        parameters: [String: Any]? = nil
    ) async throws -> Data {
        return try await request(path: path, method: .get, parameters: parameters)
    }
    
    // フォームアップロード用
    private static func createFormDataBody(params: [String: Any]) -> Data? {
        let parameterArray = params.map { (key, value) -> String in
            let escapedKey = key.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? key
            let escapedValue = "\(value)".addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? "\(value)"
            return "\(escapedKey)=\(escapedValue)"
        }
        let bodyString = parameterArray.joined(separator: "&")
        return bodyString.data(using: .utf8)
    }
}
