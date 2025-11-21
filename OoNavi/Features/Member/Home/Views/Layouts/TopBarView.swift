//
//  TopBarView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/05.
//

import SwiftUI

@MainActor
struct TopBarView: View {
    @Environment(\.colorScheme) private var colorScheme
    
    let userName: String
    let avatar: String
    let calendar: [CalendarItem]
    let todayWeather: WeatherItem?
    let tomorrowWeather: WeatherItem?
    private let baseURL = EnvConfig.baseUrl
    
    //  日付
    private var todayString: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "yyyy年MM月dd日 (E)"
        return formatter.string(from: .now)
    }
    
    // カレンダー情報
    private var rokuyouText: String {
        guard let cal = calendar.first else { return "" }
        return !cal.holiday.isEmpty ? "祝日" : cal.rokuyou
    }
    
    // Body
    var body: some View {
        HStack(alignment: .center) {
            
            // Left: Logo + Weather + Calendar
            HStack(spacing: 0) {
                logoView
                VStack(alignment: .leading, spacing: 0) {
                    if let today = todayWeather {
                        weatherRow(label: "今日", weather: today)
                    }
                    if let tomorrow = tomorrowWeather {
                        weatherRow(label: "明日", weather: tomorrow)
                    }
                }
                if let cal = calendar.first {
                    calendarView(cal)
                        .padding(.leading, 6)
                }
            }
            
            Spacer()
            
            // Right: Avatar + Username
            VStack(spacing: 2) {
                avatarView(url: avatar)
                Text(userName)
                    .font(.customfont(.medium, fontSize: 12))
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .foregroundColor(Color.colorSystem(for: colorScheme))
                    .multilineTextAlignment(.center)
                    .frame(width: 72)
            }
        }
        .padding(4)
        .background(Color.bgCard(for: colorScheme))
        .cornerRadius(8)
        .shadow(color: Color(hex: "282A2D").opacity(0.04), radius: 4, x: 0, y: 2)
    }
}

// Subviews
private extension TopBarView {
    
    var logoView: some View {
        Image("logo")
            .resizable()
            .scaledToFit()
            .frame(width: 60)
            .onTapGesture {
                UIApplication.shared.open(baseURL)
            }
    }
    
    func weatherRow(label: String, weather: WeatherItem) -> some View {
        HStack(spacing: 3) {
            AsyncImage(url: URL(string: weather.icon)) { phase in
                switch phase {
                case .success(let image):
                    image.resizable()
                        .scaledToFit()
                        .frame(width: 25, height: 18)
                default:
                    ProgressView().frame(width: 25, height: 18)
                }
            }
            
            HStack(spacing: 2) {
                Text("\(label) ")
                    .font(.customfont(.medium, fontSize: 12))
                    .onTapGesture {
                        if let url = URL(string: weather.url) {
                            UIApplication.shared.open(url)
                        }
                    }

                Text("\(weather.minTemp)")
                    .foregroundColor(.blue)
                    .font(.customfont(.medium, fontSize: 10))

                Text("-")
                    .font(.customfont(.medium, fontSize: 10))

                Text("\(weather.temp)°C")
                    .foregroundColor(.red)
                    .font(.customfont(.medium, fontSize: 10))

                Text(" \(weather.rainProbability)")
                    .foregroundColor(.gray)
                    .font(.customfont(.medium, fontSize: 10))
            }

        }
        .foregroundColor(Color.colorSystem(for: colorScheme))
        .lineLimit(1)
        .truncationMode(.tail)
        .layoutPriority(1)
    }
    
    func calendarView(_ calendar: CalendarItem) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(todayString)
                .font(.customfont(.medium, fontSize: 12))
                .foregroundColor(Color.colorSystem(for: colorScheme))
                .onTapGesture {
                    if let url = URL(string: calendar.url) {
                        UIApplication.shared.open(url)
                    }
                }
            
            HStack(spacing: 4) {
                (
                    Text("旧暦 ")
                    + Text("\(calendar.kyurekim)月\(calendar.kyurekid)日")
                        .foregroundColor(.gray)
                )
                .font(.customfont(.medium, fontSize: 12))
                .foregroundColor(Color.colorSystem(for: colorScheme))
                
                Text(rokuyouText)
                    .font(.customfont(.medium, fontSize: 12))
                    .foregroundColor((rokuyouText == "大安" || rokuyouText == "祝日") ? .red : .blue)
                    .onTapGesture {
                        if let url = URL(string: calendar.url) {
                            UIApplication.shared.open(url)
                        }
                    }
            }
        }
    }
    
    func avatarView(url: String) -> some View {
        Group {
            if let url = URL(string: url), !url.absoluteString.isEmpty {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable()
                            .scaledToFit()
                            .frame(width: 22, height: 22)
                            .clipShape(Circle())
                    default:
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 22, height: 22)
                            .foregroundColor(.secondary)
                    }
                }
            } else {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                    .foregroundColor(.secondary)
            }
        }
    }
}

#Preview {
    TopBarView(
        userName: "令和",
        avatar: "https://oonavi.jp/img/avatars/FIQ8K.png",
        calendar: [
            CalendarItem(
                daimyoubiflg: false,
                eto: "巳",
                gengo: "令和",
                hitotubuflg: true,
                holiday: "祝日",
                inreki: "霜月",
                kyurekid: 5,
                kyurekim: 11,
                kyurekiy: 2025,
                rokuyou: "大安",
                sekki: "",
                tensyabiflg: false,
                wareki: 9,
                week: "木",
                zyunisi: "酉",
                zyusi: "乙",
                url: ""
            )
        ],
        todayWeather: WeatherItem(icon: "https://static.tenki.jp/images/icon/forecast-days-weather/01_n.png", title: "晴", temp: "15", minTemp: "8", rainProbability: "10%", url: "https://tenki.jp/"),
        tomorrowWeather: WeatherItem(icon: "https://static.tenki.jp/images/icon/forecast-days-weather/09.png", title: "曇時々晴", temp: "17", minTemp: "9", rainProbability: "20%", url: "https://tenki.jp/forecast/3/?date=2")
    )
}
