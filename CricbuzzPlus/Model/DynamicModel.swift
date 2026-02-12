//
//  DynamicModel.swift
//  CricbuzzPlus
//
//  Created by Admin on 20/07/24.
//

import Foundation

enum DynamicObject: Codable {
    
    case double(Double)
    case float(Float)
    case string(String)
    case int(Int)
    case bool(Bool)
    case jsonNul(JSONNull)

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(Double.self) {
            self = .double(x)
            return
        }
        if let x = try? container.decode(Float.self) {
            self = .float(x)
            return
        }
        if let x = try? container.decode(String.self) {
            self = .string(x)
            return
        }
        if let x = try? container.decode(Int.self) {
            self = .int(x)
            return
        }
        if let x = try? container.decode(Bool.self) {
            self = .bool(x)
            return
        }
        if let x = try? container.decode(JSONNull.self) {
            self = .jsonNul(x)
            return
        }
        throw DecodingError.typeMismatch(DynamicObject.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for Amount"))
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .double(let x):
            try container.encode(x)
        case .float(let x):
            try container.encode(x)
        case .string(let x):
            try container.encode(x)
        case .int(let x):
            try container.encode(x)
        case .bool(let x):
            try container.encode(x)
        case .jsonNul(_):
            try container.encodeNil()
        }
    }
    
    var value: String {
        switch self {
        case .double(let value):
            return "\(value)"
        case .float(let value):
            return "\(value)"
        case .string(let value):
            return value
        case .int(let value):
            return "\(value)"
        case .bool(let value):
            return "\(value)"
        case .jsonNul(_):
            return "null"
        }
    }
}


class JSONNull: Codable, Hashable {

    public static func == (lhs: JSONNull, rhs: JSONNull) -> Bool {
        return true
    }

    public var hashValue: Int {
        return 0
    }

    public init() {}

    public required init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if !container.decodeNil() {
            throw DecodingError.typeMismatch(JSONNull.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for JSONNull"))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encodeNil()
    }
}
