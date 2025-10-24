//
//  FilterView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 2/9/2568 BE.
//

import SwiftUI

struct FilterView: View {
	var baseCurrencies: [CurrencyModel] = []
	
	@Binding var selectedCurrencies: [String]
	@Binding var selectAll: Bool
	
	init(
		baseCurrencies: [CurrencyModel],
		selectedCurrencies: Binding<[String]>,
		selectAll: Binding<Bool>
	) {
		self.baseCurrencies = baseCurrencies
		self._selectedCurrencies = selectedCurrencies
		self._selectAll = selectAll
	}
	
	var body: some View {
		List {
			Section {
				MultipleSelectionRow(
					title: "All currencies",
					isSelected: selectAll
				) {
					selectAll = !selectAll
					
					self.selectedCurrencies = []
				}
			}
			
			Section {
				ForEach(
					Array(
						baseCurrencies.enumerated()
					),
					id: \.offset
				) { index, currency in
					MultipleSelectionRow(
						title: currency.name,
						isSelected: self.selectedCurrencies.contains(
							currency.code
						)
					) {
						if self.selectedCurrencies.contains(
							currency.code
						) {
							self.selectedCurrencies.removeAll(where: {$0==currency.code})
						} else {
							self.selectedCurrencies.append(currency.code)
							selectAll = false
						}
					}
				}
			}
		}
		.onDisappear() {
			NotificationCenter.default.post(
				name: NotificationIdentifier.FilterViewDidDisappear,
				object: nil
			)
		}
	}
}
