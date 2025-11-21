//
//  LoginViewModel.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import SwiftUI
import Combine

final class LoginViewModel: ObservableObject {
    static var shared: LoginViewModel = LoginViewModel()
    
    @Published var userName: String = ""
    @Published var password: String = ""
    @Published var isShowPassword: Bool = false
    
    @Published var isLoading: Bool = false
    @Published var isError: Bool = false
    @Published var navigateToHome: Bool = false
    @Published var status: Int? = 500
    @Published var message: String? = ""
    @Published var data: [String: CodableValue]? = nil
    @Published var errorData = LoginError()
    
    func login() async {
        guard !userName.isEmpty, !password.isEmpty else {
            isError = true
            message = "必須項目を入力してください。"
            data = nil
            
            return
        }
        
        // 初期化設定
        isLoading = true
        message = ""
        errorData = LoginError()
        
        do {
            let response = try await AuthApi.login(userName: userName, password: password)
            isLoading = false
            status = response.status ?? 0
            
            if (200..<300).contains(status ?? 500) {
                // 正常
                isError = false
                
                if let codableData = response.data,
                   case .object(let dictionary) = codableData {
                    // トークン保存
                    if let token = dictionary["token"]?.stringValue,
                       let expiresIn = dictionary["expires_in"]?.intValue {
                        AuthManager.shared.saveToken(token, expiresIn: expiresIn)
                    }
                } else {
                    data = nil
                }
                // HomeViewへ遷移する
                DispatchQueue.main.async {
                    self.navigateToHome = true
                }
                
            } else {
                // 異常
                isError = true
                message = response.message
                data = nil
                
                if let codableData = response.data,
                   case .object(let dictionary) = codableData {
                    var errors = LoginError()
                    errors.user_name = dictionary["user_name"]?.stringValue ?? ""
                    errorData = errors
                }
            }
            
        } catch {
            isLoading = false
            status = 500
            isError = true
            message = "通信エラーが発生しました。"
           
            ErrorLogger.shared.log(error.localizedDescription)
        }
    }
}
