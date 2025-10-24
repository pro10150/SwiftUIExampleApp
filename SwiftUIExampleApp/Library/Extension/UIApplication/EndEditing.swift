//
//  EndEditing.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 2/9/2568 BE.
//

import UIKit

extension UIApplication {
	func endEditing() {
		sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
	}
}
