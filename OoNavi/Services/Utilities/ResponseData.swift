//
//  ResponseData.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import Foundation

struct ResponseData<T: Decodable>: Decodable {
    var status: Int? = 0
    var message: String? = ""
    var data: T? = nil
}

enum CodableValue: Codable {
    case string(String)
    case int(Int)
    case double(Double)
    case bool(Bool)
    case object([String: CodableValue])
    case array([CodableValue])
    case null
    
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        
        if container.decodeNil() {
            self = .null
        } else if let intVal = try? container.decode(Int.self) {
            self = .int(intVal)
        } else if let doubleVal = try? container.decode(Double.self) {
            self = .double(doubleVal)
        } else if let boolVal = try? container.decode(Bool.self) {
            self = .bool(boolVal)
        } else if let stringVal = try? container.decode(String.self) {
            self = .string(stringVal)
        } else if let dictVal = try? container.decode([String: CodableValue].self) {
            self = .object(dictVal)
        } else if let arrayVal = try? container.decode([CodableValue].self) {
            self = .array(arrayVal)
        } else {
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Unsupported JSON type")
        }
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let s):
            try container.encode(s)
        case .int(let i):
            try container.encode(i)
        case .double(let d):
            try container.encode(d)
        case .bool(let b):
            try container.encode(b)
        case .object(let o):
            try container.encode(o)
        case .array(let a):
            try container.encode(a)
        case .null:
            try container.encodeNil()
        }
    }
    
    // 値取得
    var stringValue: String? {
        if case let .string(s) = self { return s }
        return nil
    }
    
    var intValue: Int? {
        if case let .int(i) = self { return i }
        return nil
    }
    
    var doubleValue: Double? {
        if case let .double(d) = self { return d }
        return nil
    }
    
    var boolValue: Bool? {
        if case let .bool(b) = self { return b }
        return nil
    }
    
    var objectValue: [String: CodableValue]? {
        if case let .object(o) = self { return o }
        return nil
    }
    
    var arrayValue: [CodableValue]? {
        if case let .array(a) = self { return a }
        return nil
    }
}
