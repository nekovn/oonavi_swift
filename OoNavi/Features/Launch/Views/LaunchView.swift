//
//  LaunchView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import SwiftUI

struct LaunchView: View {
    @StateObject var viewModel = LaunchViewModel()
    @Binding var isActive: Bool

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            Image(viewModel.state.logoName)
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
        }
        .onAppear {
            viewModel.startLaunch {
                isActive = true
            }
        }
    }
}
