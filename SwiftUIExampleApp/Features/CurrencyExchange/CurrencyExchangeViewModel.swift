//
//  CurrencyExchangeViewModel.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

class CurrencyExchangeViewModel: ObservableObject {
	
	private var currencyExchangeRate: [String: Double] = [:]
	
	@Published var currency: CurrencyModel = .init(
		symbol: "",
		name: "",
		symbolNative: "",
		decimalDigits: 0,
		rounding: 0,
		code: "",
		namePlural: "",
		type: ""
	)
	@Published var baseCurrencies: [String: CurrencyModel] = [:]
	@Published var showCurrencyExchangeRate: [String: Double] = [:]
	
	@Published var amount: Double = 0.0
	@Published var selectedCurrencies: [String] = []
	@Published var selectAll: Bool = true
	
	// MARK: - Error
	
	@Published var errorMessage: customAlertModel = customAlertModel()
	@Published var presentLoading: Bool = false
	@Published var presentError: Bool = false
	
	init () {
		
	}
}

// MARK: - Functions
extension CurrencyExchangeViewModel {
	func getCurrencyExchangeRate() {
		Task {
			await fetchCurrencyExchangeData()
		}
	}
	
	func filterCurrencyExchangeRates() {
		if selectAll {
			showCurrencyExchangeRate = currencyExchangeRate
		} else {
			showCurrencyExchangeRate = currencyExchangeRate
			var results: [String: Double] = [:]
			selectedCurrencies.forEach { currency in
				let result = showCurrencyExchangeRate.filter({ $0.key == currency })
				results = results.merging(result, uniquingKeysWith: { $1 })
			}
			showCurrencyExchangeRate = results
		}
	}
}

// MARK: - Services
extension CurrencyExchangeViewModel {
	func fetchCurrencyExchangeData() async {
		displayIndicater(isShow: true)
		
		let params = [
			"base_currency": currency.code,
			"currencies": selectAll ? "" : selectedCurrencies.joined(separator: ",")
		]
		
		DispatchQueue.main.async {
			Task {
				do {
					guard let downloadedData: CurrencyExchangeDataModel = await WebService().downloadData(
						fromURL: "https://api.freecurrencyapi.com/v1/latest",
						params: params
					) else {
						self.displayIndicater(isShow: false)
						return
					}
					
					self.displayIndicater(isShow: false)
					self.currencyExchangeRate = downloadedData.data
					self.showCurrencyExchangeRate = downloadedData.data
				}
			}
		}
	}
}

// MARK: - Error
extension CurrencyExchangeViewModel {
	func handleError(message: String, titileButton: String) {
		displayError(
			alertType: .message,
			title: "",
			detail: message,
			buttonTitle: titileButton,
			action: {}
		)
	}
	
	func displayError(alertType: customAlertType, title: String, detail: String, buttonTitle: String, action: @escaping (() -> Void)) {
		if !presentError {
			errorMessage = customAlertModel(alertType: alertType, title: title, detail: detail, rightTitle: buttonTitle, rightAction: action)
			presentError = true
		}
	}
	
	func displayPopupTwoButton(alertType: customAlertType,
							   title: String,
							   detail: String,
							   buttonLeftTitle: String,
							   actionLeft: @escaping (() -> Void),
							   buttonRightTitle: String,
							   actionRight: @escaping (() -> Void)) {
		if !presentError {
			errorMessage = customAlertModel(alertType: alertType,
											title: title,
											detail: detail,
											leftTitle: buttonLeftTitle,
											leftAction: actionLeft,
											rightTitle: buttonRightTitle,
											rightAction: actionRight)
			presentError = true
		}
	}
	
	func displayIndicater(isShow: Bool) {
		DispatchQueue.main.async {
			self.presentLoading = !self.presentLoading && isShow && !self.presentError
		}
	}
}
