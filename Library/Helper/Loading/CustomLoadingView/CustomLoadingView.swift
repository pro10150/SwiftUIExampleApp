//
//  CustomLoadingView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

//import SDWebImageSwiftUI
//import SwiftUI
//
//struct CustomLoadingView: ViewModifier {
//	@Binding var isShow: Bool
//	
//	func body(content: Content) -> some View {
//		ZStack() {
//			content
//				.zIndex(isShow ? 0 : 999 )
//			
//			Color(hex: "201E1F")
//				.opacity(isShow ? 0.75 : 0)
//				.ignoresSafeArea()
//			
//			if isShow {
//				VStack {
//					LottieLoadingView(
//						animationFileName: "Animation - 1717649275680",
//						loopMode: .loop
//					)
//					.frame(width: 100, height: 100)
//				}
//				.opacity(isShow ? 1 : 0)
//				.ignoresSafeArea()
//			}
//		}
//	}
//}
//
//struct CustomActivityIndicator: View {
//	@Binding var isShow: Bool
//	
//	var body: some View {
//		AnimatedImage(url: URL(string: "https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExYjhndnl0ZzY4b2tqYmx5OHN2ZTEybWF0ZW1hbXVoemdwcWZyOXA1ZSZlcD12MV9naWZzX3NlYXJjaCZjdD1n/uIJBFZoOaifHf52MER/giphy.gif"))
//	}
//}

