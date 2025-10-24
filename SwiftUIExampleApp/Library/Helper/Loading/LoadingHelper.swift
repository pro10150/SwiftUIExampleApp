//
//  LoadingHelper.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

extension View {
	func showSystemLoadings(isShowIndicater: Binding<Bool>) -> some View {
		modifier(SystemLoadingView(isShow: isShowIndicater))
	}
	
//	func showCustomLoading(isShowIndicater: Binding<Bool>) -> some View {
//		modifier(CustomLoadingView(isShow: isShowIndicater))
//	}
}

