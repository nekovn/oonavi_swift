//
//  LineTextField.swift
//  Tasks
//
//  Created by gomoal on 2025/10/26.
//

import SwiftUI

struct LineTextField: View {
    
    @Environment(\.colorScheme) var colorScheme
    @State var title: String = "タイトル"
    @State var placeholder: String = ""
    @State var keyboardType: UIKeyboardType = .default
    @Binding var txt: String
    
    var errorMsg: String = ""
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: 4) {
                Text(title)
                    .font(.customfont(.medium, fontSize: 16))
                    .foregroundColor(.primaryText)
           
                Text("必須")
                    .font(.customfont(.medium, fontSize: 16))
                    .foregroundColor(.textRequired)
            }

            
            TextField(placeholder, text: $txt)
                .disableAutocorrection(true)
                .keyboardType(keyboardType)
                .autocapitalization(.none)
                .foregroundColor(Color.colorSystem(for: colorScheme))
                .frame(height: 40)
            
            Divider()
            
            if !errorMsg.isEmpty {
                Text(errorMsg)
                    .font(.customfont(.medium, fontSize: 16))
                    .foregroundColor(.textRequired)
            }

        }
    }
}

struct LineSecureField: View {
    @Environment(\.colorScheme) var colorScheme
    @State var title: String = "タイトル"
    @State var placeholder: String = ""
    @Binding var txt: String
    @Binding var isShowPassword: Bool

    var redirectUrl = EnvConfig.loginUrl
    
    var body: some View {
        VStack {
            HStack {
                HStack(spacing: 4) {
                    Text(title)
                        .font(.customfont(.medium, fontSize: 16))
                        .foregroundColor(.primaryText)
               
                    Text("必須")
                        .font(.customfont(.medium, fontSize: 16))
                        .foregroundColor(.textRequired)
                }
                
                Spacer()
     
                Text("パスワードを忘れた方はこちら")
                    .font(.customfont(.bold, fontSize: 14))
                    .foregroundColor(.textTitle)
                    .onTapGesture {
                        UIApplication.shared.open(redirectUrl)
                    }
            }
            
            if (isShowPassword) {
                TextField(placeholder, text: $txt)
                    .disableAutocorrection(true)
                    .autocapitalization(.none)
                    .modifier(ShowButton(isShow: $isShowPassword))
                    .foregroundColor(Color.colorSystem(for: colorScheme))
                    .frame(height: 40)
            } else {
                SecureField(placeholder, text: $txt)
                    .autocapitalization(.none)
                    .modifier(ShowButton(isShow: $isShowPassword))
                    .foregroundColor(Color.colorSystem(for: colorScheme))
                    .frame(height: 40)
            }
            
            Divider()
        }
    }
}

#Preview {
    @Previewable @State var text: String = ""
    
    LineTextField(txt: $text)
        .padding(20)
}
