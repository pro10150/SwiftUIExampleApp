//
//  NetworkError.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

enum NetworkError: Error {
	case badUrl
	case invalidRequest
	case badResponse
	case badStatus
	case failedToDecodeResponse
}
