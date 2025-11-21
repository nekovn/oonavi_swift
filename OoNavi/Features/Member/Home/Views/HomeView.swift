//
//  HomeView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import SwiftUI

struct HomeView: View {
    @Environment(\.colorScheme) var colorScheme
    @StateObject var vm = HomeViewModel.shared
    @State private var navigateToLogin = false
    
    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoading {
                    ProgressView("読み込み中...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.systemBackground))
                } else if let homeInfo = vm.homeInfo {
                    // show main content
                    mainContent(homeInfo: homeInfo)
                } else if vm.isLoggedOut || AuthManager.shared.token == nil {
                    // Token invalid or logout → Login遷移
                    loginRequiredView(message: vm.message)
                        .onAppear {
                            navigateToLogin = true
                        }
                } else {
                    ProgressView("読み込み中...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.systemBackground))
                        .task {
                            await vm.getHomeInfo()
                        }
                }
            }
            .navigationDestination(isPresented: $navigateToLogin) {
                LoginView()
            }
            .onChange(of: vm.isLoggedOut) { _, loggedOut in
                if loggedOut {
                    navigateToLogin = true
                }
            }
        }
    }
    
    
    @ViewBuilder
    private func mainContent(homeInfo: [String: CodableValue]) -> some View {
        VStack {
            if let info = homeInfo["info"]?.asObject {
                let topBarData = TopBarData(from: info)
                TopBarView(
                    userName: topBarData.userName,
                    avatar: topBarData.avatar,
                    calendar: topBarData.calendar,
                    todayWeather: topBarData.todayWeather,
                    tomorrowWeather: topBarData.tomorrowWeather
                )
                
                if let menusArray = info["menus"]?.asArray {
                    HeaderMenuView(lists: menusArray.compactMap { LogoItem(from: $0) })
                }
                
                if let logoGroupsArray = info["logo_group"]?.asArray {
                    let logoGroups = logoGroupsArray.compactMap { GroupLogo(from: $0) }
                    LogoBoxView(lists: logoGroups)
                }
            }
            
            Spacer()
            FooterView()
        }
        .padding(.horizontal, 2)
        .background(Color.bgSystem(for: colorScheme))
        .navigationTitle("")
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .ignoresSafeArea(edges: .bottom)
    }
    
    @ViewBuilder
    private func loginRequiredView(message: String? = nil) -> some View {
        VStack(spacing: 20) {
            Image(systemName: "lock.slash")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.gray.opacity(0.7))
            
            Text(message ?? "ログインが必要です")
                .font(.title2.bold())
                .foregroundColor(.primary)
            
            Text(message != nil ? "もう一度ログインしてください。" :
                    "この画面を表示するにはログインしてください。")
            .font(.subheadline)
            .foregroundColor(.secondary)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 24)
            
            RoundButton(title: "ログイン画面へ", width: 250) {
                AuthManager.shared.clearToken()
                navigateToLogin = true
            }
            .padding(.top, 10)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
        .ignoresSafeArea()
    }
}

// Helper Structs & Extensions
fileprivate struct TopBarData {
    let userName: String
    let avatar: String
    let calendar: [CalendarItem]
    let todayWeather: WeatherItem?
    let tomorrowWeather: WeatherItem?
    
    init(from dict: [String: CodableValue]) {
        userName = dict["user_name"]?.stringValue ?? ""
        avatar = dict["avatar"]?.stringValue ?? ""
        calendar = dict["calendar"]?.asObject.flatMap { [$0.toCalendarItem()] } ?? []
        if let weatherDict = dict["weather"]?.asObject {
            todayWeather = weatherDict["today"]?.asObject.flatMap { WeatherItem(from: $0) }
            tomorrowWeather = weatherDict["tomorrow"]?.asObject.flatMap { WeatherItem(from: $0) }
        } else {
            todayWeather = nil
            tomorrowWeather = nil
        }
    }
}

fileprivate extension CodableValue {
    var asObject: [String: CodableValue]? {
        if case .object(let dict) = self { return dict }
        return nil
    }
    
    var asArray: [CodableValue]? {
        if case .array(let array) = self { return array }
        return nil
    }
}

fileprivate extension [String: CodableValue] {
    func toCalendarItem() -> CalendarItem {
        CalendarItem(
            daimyoubiflg: self["daimyoubiflg"]?.boolValue ?? false,
            eto: self["eto"]?.stringValue ?? "",
            gengo: self["gengo"]?.stringValue ?? "",
            hitotubuflg: self["hitotubuflg"]?.boolValue ?? false,
            holiday: self["holiday"]?.stringValue ?? "",
            inreki: self["inreki"]?.stringValue ?? "",
            kyurekid: self["kyurekid"]?.intValue ?? 0,
            kyurekim: self["kyurekim"]?.intValue ?? 0,
            kyurekiy: self["kyurekiy"]?.intValue ?? 0,
            rokuyou: self["rokuyou"]?.stringValue ?? "",
            sekki: self["sekki"]?.stringValue ?? "",
            tensyabiflg: self["tensyabiflg"]?.boolValue ?? false,
            wareki: self["wareki"]?.intValue ?? 0,
            week: self["week"]?.stringValue ?? "",
            zyunisi: self["zyunisi"]?.stringValue ?? "",
            zyusi: self["zyusi"]?.stringValue ?? "",
            url: self["url"]?.stringValue ?? ""
        )
    }
}

fileprivate extension LogoItem {
    init?(from codable: CodableValue) {
        guard let dict = codable.asObject,
              let id = dict["id"]?.intValue,
              let title = dict["title"]?.stringValue,
              let url = dict["url"]?.stringValue,
              let image = dict["image"]?.stringValue,
              let place = dict["place"]?.intValue,
              let width = dict["width"]?.intValue,
              let height = dict["height"]?.intValue else { return nil }
        
        let siteName = dict["site_name"]?.stringValue ?? title
        
        self.init(id: id, title: title, siteName: siteName, url: url, image: image, place: place, width: width, height: height)
    }
}

fileprivate extension GroupLogo {
    init?(from codable: CodableValue) {
        guard let dict = codable.asObject,
              let id = dict["id"]?.intValue,
              let memo = dict["memo"]?.stringValue,
              let sort = dict["sort"]?.intValue,
              let logosArray = dict["logos"]?.asArray else { return nil }
        let logos = logosArray.compactMap { LogoItem(from: $0) }
        self.init(id: id, memo: memo, sort: sort, logos: logos)
    }
}

fileprivate extension WeatherItem {
    init?(from dict: [String: CodableValue]) {
        guard let icon = dict["icon"]?.stringValue,
              let title = dict["title"]?.stringValue,
              let temp = dict["temp"]?.stringValue,
              let minTemp = dict["minTemp"]?.stringValue,
              let rain = dict["rain_probability"]?.stringValue,
              let url = dict["url"]?.stringValue else { return nil }
        self.init(icon: icon, title: title, temp: temp, minTemp: minTemp, rainProbability: rain, url: url)
    }
}

#Preview {
    HomeView()
}
