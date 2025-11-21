//
//  RoundButton.swift
//  Tasks
//
//  Created by gomoal on 2025/10/19.
//

import SwiftUI

struct RoundButton: View {
    @State var title: String = "Title"
    @State var width: CGFloat? = nil
    
    var didTap: (() -> ())?
    
    var body: some View {
        
        //Text("ログイン画面へ")
//        .font(.headline)
//        .padding(.horizontal, 24)
//        .padding(.vertical, 12)
//        .background(Color.blue)
//        .foregroundColor(.white)
//        .clipShape(Capsule())
//        .shadow(radius: 2)
        
        
        Button {
            didTap?()
        } label: {
            Text(title)
                .font(.customfont(.bold, fontSize: 18))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .shadow(radius: 2)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .shadow(radius: 2)
        }
        .frame(
            minWidth: 0,
            maxWidth: width ?? .infinity
        )
        .background(Color.primaryApp)
        .cornerRadius(20)
        
        
    }
}



#Preview {
    RoundButton()
        .padding(20)
}
