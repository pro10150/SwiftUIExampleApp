//
//  HomeViewModel.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

private enum Constants {
	static let getCurrenciesURL: String = "https://api.freecurrencyapi.com/v1/currencies"
}

class HomeViewModel: ObservableObject {
	
	@Published var currencies: [String: CurrencyModel] = [:]
	
	@Published var errorMessage: customAlertModel = customAlertModel()
	@Published var presentLoading: Bool = false
	@Published var presentError: Bool = false
	
	init () {
	}
}

// MARK: - Functions
extension HomeViewModel {
	func getCurrencies() {
		Task {
			await fetchCurrencies()
		}
	}
}

// MARK: - Services
private extension HomeViewModel {
	func fetchCurrencies() async {
		displayIndicater(isShow: true)
		DispatchQueue.main.async {
			Task {
				do {
					guard let downloadedCurrencies: CurrencyDataModel = await WebService().downloadData(fromURL: "https://api.freecurrencyapi.com/v1/currencies") else {
						self.displayIndicater(isShow: false)
						return
					}
					
					self.displayIndicater(isShow: false)
					self.currencies = downloadedCurrencies.data
				}
				
			}
		}
	}
}

// MARK: - Error
extension HomeViewModel {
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
