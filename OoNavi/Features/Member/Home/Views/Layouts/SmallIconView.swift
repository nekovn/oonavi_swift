//
//  SmallIconView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/05.
//

import SwiftUI

struct SmallIconView: View {
    let item: LogoItem
    let defaultFloat: CGFloat = 46

    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            
            if !item.image.isEmpty,
               let url = URL(string: item.image.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") {
                
                let displayWidth = max(CGFloat(item.width), defaultFloat)
                
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: displayWidth, height: defaultFloat)
                            .padding(2)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: displayWidth, height: defaultFloat)
                            .padding(2)
                    case .failure(_):
                        Text(item.siteName)
                            .frame(width: defaultFloat + 30, height: defaultFloat, alignment: .center)
                            .lineLimit(2)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(2)
                    @unknown default:
                        EmptyView()
                    }
                }
            } else {
                Text(item.siteName)
                    .frame(width: defaultFloat + 30, height: defaultFloat, alignment: .center)
                    .lineLimit(2)
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(2)
            }
        }
        .frame(height: defaultFloat)
        .fixedSize(horizontal: true, vertical: false)
    }
}

