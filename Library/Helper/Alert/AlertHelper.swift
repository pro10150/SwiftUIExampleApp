//
//  AlertHelper.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

extension View {
	func alertSystem(isPresented: Binding<Bool>, title: String, description: String) -> some View {
		self.alert(isPresented: isPresented, content: {
			Alert(title: Text(title),
				  message: Text(description))
		})
	}
	
	func showCustomAlert(detail: Binding<customAlertModel>, isShow: Binding<Bool>, useTimer: Binding<Bool> = .constant(false)) -> some View {
		modifier(CustomAlert(detail: detail, isShow: isShow, useTimer: useTimer))
	}
	
//	func showPickerAlert(isShow: Binding<Bool>, callBackImage: @escaping ((UIImage) -> Void)) -> some View {
//		modifier(PickerAlert(isShow: isShow, callBackImage: callBackImage))
//	}
//	
//	func showPhoneAlert(isShow: Binding<Bool>, phoneList: Binding<[String]>) -> some View {
//		modifier(PhoneAlert(isShow: isShow, phoneList: phoneList))
//	}
//	
//	func showSearchFilterAlert(isShow: Binding<Bool>,
//							   filterList: Binding<[SearchFilterModel]?>,
//							   voucherFilterList: Binding<[HistoryVoucherFilterType]?>,
//							   rewardFilterList: Binding<[HistoryRewardFilterType]?>,
//							   selectedFilterIndex: Binding<Int>) -> some View {
//		modifier(
//			SearchFilterAlert(
//				isShow: isShow,
//				filterList: filterList,
//				voucherFilterList: voucherFilterList,
//				rewardFilterList: rewardFilterList,
//				selectedFilterIndex: selectedFilterIndex
//			)
//		)
//	}
//	
//	func showUrlAlert(isShow: Binding<Bool>, url: String, dismissAction: @escaping (() -> Void)) -> some View {
//		modifier(UrlAlert(isShow: isShow, url: url, dismissAction: dismissAction))
//	}
}


