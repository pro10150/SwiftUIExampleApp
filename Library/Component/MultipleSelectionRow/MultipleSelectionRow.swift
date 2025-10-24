//
//  MultipleSelectionRow.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 2/9/2568 BE.
//

import SwiftUI

struct MultipleSelectionRow: View {
	var title: String
	var isSelected: Bool
	var action: () -> Void

	var body: some View {
		Button(action: self.action) {
			HStack {
				Text(self.title)
				if self.isSelected {
					Spacer()
					Image(systemName: "checkmark")
				}
			}
		}
	}
}
