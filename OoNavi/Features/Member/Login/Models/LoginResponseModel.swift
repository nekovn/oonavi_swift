//
//  LoginResponseModel.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/12.
//

import Foundation

struct LoginResponseModel: Decodable {
    var token: String = ""
    var expires_in: Int?
}
