//
//  CurrencyModel.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import Foundation

struct CurrencyDataModel: Codable {
	var data: [String: CurrencyModel]
}

struct CurrencyModel: Identifiable, Codable {
	var id = UUID()
	
	var symbol: String
	var name: String
	var symbolNative: String
	var decimalDigits: Int
	var rounding: Int
	var code: String
	var namePlural: String
	var type: String
	
	enum CodingKeys: String, CodingKey {
		case symbol
		case name
		case symbolNative = "symbol_native"
		case decimalDigits = "decimal_digits"
		case rounding
		case code
		case namePlural = "name_plural"
		case type
	}
}
