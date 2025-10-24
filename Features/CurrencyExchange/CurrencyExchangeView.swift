//
//  CurrencyExchangeView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

private enum Constants {
	static let favoriteList: String = "favoriteList"
}

struct CurrencyExchangeView: View {
	@EnvironmentObject private var appManager: AppManager
	@StateObject var viewModel = CurrencyExchangeViewModel()
	
	let colorPalette = ColorPalette()
	let fontSet = FontSet()
	
	var currency: CurrencyModel
	var baseCurrencies: [String: CurrencyModel]
	
	@State var textAmount: String = ""
	@State var isFavorite: Bool = false
	
	// MARK: - Navigations
	@State var showFilter: Bool = false
	
	init(
		currency: CurrencyModel,
		baseCurrencies: [String: CurrencyModel]
	) {
		self.currency = currency
		self.baseCurrencies = baseCurrencies
	}
	
	var body: some View {
		VStack {
			TextField(
				"Enter amount",
				text: $textAmount
			)
			.keyboardType(
				viewModel.currency.decimalDigits == 0 ? .numberPad : .decimalPad
			)
			
			Button {
				UIApplication.shared.endEditing()
				
				if textAmount != "", let doubleAmount = Double(textAmount) {
					viewModel.amount = doubleAmount
				} else if textAmount == "" {
					viewModel.amount = 0
				}
			} label: {
				Text(
					"Convert"
				)
			}
			
			ScrollView {
				LazyVStack {
					ForEach(
						Array(
							viewModel.showCurrencyExchangeRate.enumerated()
						),
						id: \.offset
					) { index, element in
						VStack {
							HStack {
								Text(
									element.key
								)
								
								Spacer()
								
								Text(
									viewModel.amount == 0 ? "\(element.value)" : "\( viewModel.amount * element.value)"
								)
							}
							
							Divider()
						}
					}
				}
			}
		}
		.padding(
			.horizontal,
			16
		)
//		.onChange(
//			of: textAmount,
//			{ oldValue, newValue in
//				if textAmount != "", let doubleAmount = Double(textAmount) {
//					viewModel.amount = doubleAmount
//				} else if textAmount == "" {
//					viewModel.amount = 0
//				}
//			}
//		)
		.navigationTitle(
			viewModel.currency.name
		)
		.toolbar {
			Button {
				showFilter.toggle()
			} label: {
				Image(
					systemName: "slider.horizontal.3"
				)
			}
		}
		.toolbar {
			Button {
				addFavorite()
			} label: {
				Image(
					systemName: isFavorite ? "star.fill" : "star"
				)
			}
		}
		.showCustomAlert(
			detail: $viewModel.errorMessage,
			isShow: $viewModel.presentError
		)
		.showSystemLoadings(
			isShowIndicater: $viewModel.presentLoading
		)
		.onAppear {
			viewModel.currency = currency
			viewModel.baseCurrencies = baseCurrencies
			
			viewModel.getCurrencyExchangeRate()
			
			setupNotificationCenter()
			checkFavorite()
		}
		.sheet(
			isPresented: $showFilter
		) {
			FilterView(
				baseCurrencies: viewModel.baseCurrencies.values.sorted(
					by: { oldCurrency, newCurrency in
						oldCurrency.name < newCurrency.name
					}
				),
				selectedCurrencies: $viewModel.selectedCurrencies,
				selectAll: $viewModel.selectAll
			)
		}
	}
}

// MARK: - Functions
extension CurrencyExchangeView {
	func displayFilter(notification: Notification) {
		viewModel.filterCurrencyExchangeRates()
	}
	
	func setupNotificationCenter() {
		NotificationCenter.default.removeObserver(
			self
		)
		
		NotificationCenter.default.addObserver(
			forName: NotificationIdentifier.FilterViewDidDisappear,
			object: nil,
			queue: nil
		) { notification in
			self.displayFilter(notification: notification)
		}
	}
	
	func checkFavorite() {
		if let favoriteList = UserDefaults.standard.array(
			forKey: Constants.favoriteList
		) as? [String] {
			if favoriteList.contains(where: { $0 == viewModel.currency.code }) {
				isFavorite = true
			} else {
				isFavorite = false
			}
		} else {
			isFavorite = false
		}
	}
	
	func addFavorite() {
		if var favoriteList = UserDefaults.standard.array(
			forKey: Constants.favoriteList
		) as? [String] {
			if !favoriteList.contains(currency.code) {
				favoriteList.append(currency.code)
				UserDefaults.standard.set(favoriteList, forKey: Constants.favoriteList)
				isFavorite = true
			} else {
				isFavorite = false
			}
		} else {
			let favoriteList: [String] = [currency.code]
			UserDefaults.standard.set(favoriteList, forKey: Constants.favoriteList)
			isFavorite = true
		}
	}
}
