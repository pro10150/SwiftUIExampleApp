//
//  FavoriteViewModel.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 2/9/2568 BE.
//

import Foundation

class FavoriteViewModel: ObservableObject {
	
	@Published var errorMessage: customAlertModel = customAlertModel()
	@Published var presentLoading: Bool = false
	@Published var presentError: Bool = false
	
	init () {
		
	}
}

// MARK: - Functions
extension FavoriteViewModel {
	
}

// MARK: - Services
extension FavoriteViewModel {
	
}

// MARK: - Error
extension FavoriteViewModel {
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
