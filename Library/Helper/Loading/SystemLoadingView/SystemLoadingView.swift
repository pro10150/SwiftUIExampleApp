//
//  SystemLoadingView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import Foundation
import SwiftUI
import UIKit

struct SystemLoadingView: ViewModifier {
	@Binding var isShow: Bool
	
	func body(content: Content) -> some View {
		ZStack {
			content
				.zIndex(isShow ? 0 : 999 )
			
			Color(hex: "201E1F")
				.opacity(isShow ? 0.6 : 0)
				.ignoresSafeArea()
			
			ActivityIndicator(isShow: $isShow,
							  style: .medium)
				.opacity(isShow ? 1 : 0)
				.ignoresSafeArea()
				.frame(width: 50, height: 50)
		}
	}
}

struct ActivityIndicator: UIViewRepresentable {
	@Binding var isShow: Bool
	let style: UIActivityIndicatorView.Style
	
	func makeUIView(context: UIViewRepresentableContext<ActivityIndicator>) -> UIActivityIndicatorView {
		return UIActivityIndicatorView(style: style)
	}
	
	func updateUIView(_ uiView: UIActivityIndicatorView, context: UIViewRepresentableContext<ActivityIndicator>) {
		isShow ? uiView.startAnimating() : uiView.stopAnimating()
	}
}


