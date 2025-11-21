//
//  HomeView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var vm = LoginViewModel.shared
    @State private var navigateToHome = false // 🔹 Biến điều hướng
    
    var appName = EnvConfig.appName
    var redirectUrl = EnvConfig.registerUrl
    
    var body: some View {
        NavigationStack {
            ZStack {
                Image("bottom_bg")
                    .resizable()
                    .scaledToFill()
                    .frame(width: .screenWidth, height: .screenHeight)
                
                VStack {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150)
                        .padding(.bottom, .screenWidth * 0.1)
                    
                    Text("ログイン")
                        .font(.customfont(.bold, fontSize: 26))
                        .foregroundColor(.primaryText)
                        .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, .screenWidth * 0.1)
                    
                    LineTextField(
                        title: "ユーザー名",
                        keyboardType: .emailAddress,
                        txt: $vm.userName,
                        errorMsg: vm.errorData.user_name
                    )
                    .padding(.bottom, .screenWidth * 0.05)
                    
                    LineSecureField(
                        title: "パスワード",
                        placeholder: "****************",
                        txt: $vm.password,
                        isShowPassword: $vm.isShowPassword
                    )
                    .padding(.bottom, .screenWidth * 0.02)
                    
                    RoundButton(title: "ログイン", width: 250) {
                        Task {
                            await vm.login()
                            if !vm.isError {
                                await HomeViewModel.shared.getHomeInfo()
                                
                                navigateToHome = true
                            }
                        }
                    }
                    .disabled(vm.isLoading)
                    .opacity(vm.isLoading ? 0.5 : 1)
                    .padding(.bottom, .screenWidth * 0.05)
                    
                    HStack {
                        Text("初めて利用しますか？")
                            .font(.customfont(.bold, fontSize: 14))
                            .foregroundColor(.primaryText)
                        
                        Text("登録")
                            .font(.customfont(.bold, fontSize: 14))
                            .foregroundColor(.primaryApp)
                            .onTapGesture {
                                UIApplication.shared.open(redirectUrl)
                            }

                    }
                    
                    Spacer()
                }
                .padding(.top, .topInsets + 64)
                .padding(.horizontal, 20)
                .padding(.bottom, .bottomInsets)
                
            }
            .alert(isPresented: $vm.isError) {
                Alert(
                    title: Text(appName),
                    message: Text(vm.message ?? ""),
                    dismissButton: .default(Text("OK"))
                )
            }
            .background(Color.white)
            .navigationTitle("")
            .navigationBarBackButtonHidden(true)
            .navigationBarHidden(true)
            .ignoresSafeArea()
            .navigationDestination(isPresented: $navigateToHome) {
                HomeView()
                    .navigationBarBackButtonHidden(true)
            }
        }
        .onAppear {
            if AuthManager.shared.token != nil, AuthManager.shared.isTokenValid {
                navigateToHome = true
            }
        }
    }
}


#Preview {
    AuthManager.shared.clearToken()
    return LoginView()  
}

