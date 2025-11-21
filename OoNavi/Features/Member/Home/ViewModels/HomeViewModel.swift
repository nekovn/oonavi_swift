//
//  LoginViewModel.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import SwiftUI
import Combine

final class HomeViewModel: ObservableObject {
    static var shared: HomeViewModel = HomeViewModel()
    
    @Published var homeInfo: [String: CodableValue]? = nil
    @Published var isLoading: Bool = false
    @Published var isLoggedOut: Bool = false
    @Published var message: String?
    
    
    func getHomeInfo() async {
        //有効トークンチェック
        guard let _ = AuthManager.shared.token, AuthManager.shared.isTokenValid else {
            //ログアウト
            AuthManager.shared.clearToken()
            isLoggedOut = true
            return
        }
        
        isLoading = true
        
        do {
            let response = try await AuthApi.getInfo()
            isLoading = false
            
            if (200..<300).contains(response.status ?? 500) {
                if let codableData = response.data,
                   case .object(let dictionary) = codableData {
                    
                    homeInfo = dictionary

                }
            } else {
                //有効期限切れた場合、ログアウトすること
                AuthManager.shared.clearToken()
                isLoggedOut = true
            }
            
        } catch {
            isLoading = false
            message = "通信エラーが発生しました。"
            AuthManager.shared.clearToken()
            isLoggedOut = true
            
            ErrorLogger.shared.log(error.localizedDescription)
        }
    }
    
    
    
}
