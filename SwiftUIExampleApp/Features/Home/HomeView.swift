//
//  HomeView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

struct HomeView: View {
	@AppStorage("selectedLanguage") private var language = LocalizationManager.shared.language
	@EnvironmentObject private var appManager: AppManager
	// Don't use ObservedObject to init viewModel as it'd create a new viewModel object each time the view refresh.
	@StateObject var viewModel = HomeViewModel()
	@Environment(\.safeAreaInsets) private var safeAreaInsets
	
	@State var currentCurrency: CurrencyModel? = nil
	
	// MARK: - Navigation
	@State var navigateToCurrencyExchange: Bool = false
	
	var body: some View {
		ZStack {
			ScrollView {
				VStack {
					LazyVStack(
						alignment: .leading,
						spacing: 16
					) {
						ForEach(
							Array(
								viewModel.currencies
							),
							id: \.key
						) { index, element in
							VStack {
								Button {
									currentCurrency = element
									navigateToCurrencyExchange.toggle()
								} label: {
									HStack {
										Text(
											element.name
										)
										
										Spacer()
										
										HStack {
											Text(
												element.symbol
											)
											
											Image(
												systemName: "chevron.forward"
											)
										}
									}
									.padding(
										.horizontal,
										16
									)
								}
								
								Divider()
							}
						}
					}
					
					Spacer(
						minLength: 80
					)
				}
			}
			
			VStack {
				if navigateToCurrencyExchange {
					if let currentCurrency = currentCurrency {
						NavigationLink(
							destination: CurrencyExchangeView(
								currency: currentCurrency,
								baseCurrencies: viewModel.currencies
							),
							isActive: $navigateToCurrencyExchange
						) {
							EmptyView()
						}
					}
				}
			}
		}
		.navigationTitle(
			"Select Currency"
		)
		.showCustomAlert(
			detail: $viewModel.errorMessage,
			isShow: $viewModel.presentError
		)
		.showSystemLoadings(
			isShowIndicater: $viewModel.presentLoading
		)
		.onAppear {
			if viewModel.currencies.isEmpty {
				viewModel.getCurrencies()
			}
		}
	}
}
