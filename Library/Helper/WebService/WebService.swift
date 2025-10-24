//
//  WebService.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

class WebService: Codable {
	func downloadData<T: Codable>(
		fromURL: String,
		params: Dictionary<String, String>? = nil
	) async -> T? {
		let apiKey = "fca_live_LeQxQTE98edYGsoVQVa1LLByedcbRDvrKsQibcXF"
		do {
			guard let url = URL(string: fromURL) else { throw NetworkError.badUrl }
			var request = URLRequest(url: url)
			request.httpMethod = "GET"
			request.setValue(apiKey, forHTTPHeaderField: "apikey")
			if let params = params {
				params.forEach { key, value in
					request.setValue(
						value,
						forHTTPHeaderField: key
					)
				}
			}
			let (data, response) = try await URLSession.shared.data(for: request)
			guard let response = response as? HTTPURLResponse else { throw NetworkError.badResponse }
			guard response.statusCode >= 200 && response.statusCode < 300 else { throw NetworkError.badStatus }
			guard let decodedResponse = try? JSONDecoder().decode(T.self, from: data) else { throw NetworkError.failedToDecodeResponse }
			
			return decodedResponse
		} catch NetworkError.badUrl {
			print("There was an error creating the URL")
		} catch NetworkError.badResponse {
			print("Did not get a valid response")
		} catch NetworkError.badStatus {
			print("Did not get a 2xx status code from the response")
		} catch NetworkError.failedToDecodeResponse {
			print("Failed to decode response into the given type")
		} catch {
			print("An error occured downloading the data")
		}
		
		return nil
	}
}

