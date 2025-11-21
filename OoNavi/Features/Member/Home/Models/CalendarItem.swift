
//
//  MenuItem.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/12.
//

import Foundation

struct CalendarItem: Codable {
    var daimyoubiflg: Bool           // false
    var eto: String                  // "巳"
    var gengo: String                // "令和"
    var hitotubuflg: Bool            // true
    var holiday: String              // ""
    var inreki: String               // "霜月"
    var kyurekid: Int                // 23
    var kyurekim: Int                // 9
    var kyurekiy: Int                // 2025
    var rokuyou: String              // "先勝"
    var sekki: String                // ""
    var tensyabiflg: Bool            // false
    var wareki: Int                  // 7
    var week: String                 // "水"
    var zyunisi: String              // "酉"
    var zyusi: String                // "乙"
    var url: String
}
