//
//  FooterView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/05.
//

import SwiftUI

struct FooterView: View {
    @Environment(\.colorScheme) var colorScheme
  
    private let links: [(title: String, url: String)] = [
        ("OoNaviについて", "https://oonavi.jp/about"),
        ("会社概要", "https://gomoal.co.jp"),
        ("免責事項", "https://oonavi.jp/copyright"),
        ("お問い合わせ", "https://oonavi.jp/inquiry")
    ]
    
    var body: some View {
        VStack(spacing: 4) {
            // Links
            HStack(spacing: 2) {
                ForEach(links.indices, id: \.self) { index in
                    let item = links[index]
                    
                    Link(item.title, destination: URL(string: item.url)!)
                        .buttonStyle(LinkStyle())

                    if index < links.count - 1 {
                        Divider()
                            .frame(height: 14)
                            .background(Color.gray)
                    }
                }
            }
            .padding(.bottom, 8)
            .overlay(
                Divider()
                    .background(Color.gray.opacity(0.3))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom),
                alignment: .bottom
            )
            .frame(maxWidth: .infinity)
            
            // Copyright
            Text("© 2013-2025, Gomoal Co., Ltd. All Rights Reserved.")
                .frame(width: .screenWidth, height: 25)
                .font(.customfont(.medium, fontSize: 12))
                .foregroundColor(.secondaryText)
                .padding(.bottom, 2)
                .multilineTextAlignment(.center)
            
        }
        .frame(width: .screenWidth, height: 80)
        .background(Color.bgCard(for: colorScheme))
        .shadow(color: Color(hex: "282A2D").opacity(0.04), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    FooterView()
}
