//
//  CustomAlert.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

struct CustomAlert: ViewModifier {
	@Binding var detail: customAlertModel
	@Binding var isShow: Bool
	@Binding var useTimer: Bool
	@State var timeRemaining = 2
	@State private var timer = Timer.publish(every: 100, on: .main, in: .common).autoconnect()
	
	func body(content: Content) -> some View {
		ZStack {
			content
				.zIndex(isShow ? 0 : 999 )
			
			if isShow {
				Color(hex: "201E1F")
					.opacity(isShow ? 0.6 : 0)
					.onTapGesture {
						if let action = detail.doneAction {
							isShow = false
							action()
						}
					}
					.onReceive(timer) { _ in
						if useTimer {
							if timeRemaining > 0 {
								timeRemaining -= 1
							} else {
								self.pushTimer()
							}
						} else {
							timer.upstream.connect().cancel()
						}
					}
	//				.onAppear {
				//					startTimer()
				//				}
					.ignoresSafeArea()
				
				CustomAlertView(detail: $detail, isShow: $isShow)
					.opacity(isShow ? 1 : 0)
			}
		}
		.onChange(
			of: isShow,
			perform: { value in
				if isShow {
					startTimer()
				}
			}
		)
	}
	
	func pushTimer() {
		if let action = detail.doneAction {
			isShow = false
			action()
		}
		self.timer.upstream.connect().cancel()
	}
	
	func startTimer() {
		timeRemaining = 2
		self.timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
	}
}

struct CustomAlertView: View {
	@Binding var detail: customAlertModel
	@Binding var isShow: Bool
	
	let fontSet = FontSet()
	let colorPalette = ColorPalette()
	let language = LocalizationManager.shared.language
	
	var body: some View {
		ZStack {
			VStack(spacing: 0)  {
				if detail.alertType == .noButtonMessage {
					HStack(
						spacing: 0
					) {
						Spacer()
						
						if let actionRight = detail.rightAction {
							Button {
								isShow = false
								actionRight()
							} label: {
								Image(
									"ic_close"
								)
								.resizable()
								.foregroundColor(
									colorPalette.color(
										style: .buttonForegroundSecondary
									)
								)
								.frame(
									width: 32,
									height: 32
								)
							}
						}
					}
				}
				
				switch detail.alertType {
				case .error:
					Image("ic_error")
						.resizable()
						.frame(width: 68, height: 68)
					
					Spacer()
						.frame(height: 16)
				case .warning:
					Image("ic_warning")
						.resizable()
						.frame(width: 68, height: 68)
					
					Spacer()
						.frame(height: 16)
				case .success:
					Image("ic_success")
						.resizable()
						.frame(width: 68, height: 68)
					
					Spacer()
						.frame(height: 16)
					
				case .message, .noButtonMessage:
					EmptyView()
				}
				
				if let title = detail.title {
					Text(title)
						.font(fontSet.font(style: .textXLBold))
						.foregroundColor(colorPalette.color(style: .textPrimary))
						.multilineTextAlignment(.center)
					
					Spacer()
						.frame(height: 8)
				}
				
				if let detailAlert = detail.detail {
					Text(detailAlert)
						.font(fontSet.font(style: .textCompactSMRegular))
						.foregroundColor(colorPalette.color(style: .textSecondaryDark))
						.multilineTextAlignment(.center)
					
					if detail.alertType != .noButtonMessage {
						Spacer()
							.frame(height: 20)
					}
				}
				
				if detail.alertType != .noButtonMessage && !(detail.leftTitle == nil && detail.leftAction == nil && detail.rightTitle == nil && detail.rightAction == nil) {
				
				Divider()
					.padding(.horizontal, -16)
				
					Spacer()
						.frame(height: 24)
					
					HStack(spacing: 12) {
						if let actionLeft = detail.leftAction {
							Button(action: {
								isShow = false
								actionLeft()
							}, label: {
								ZStack {
									RoundedRectangle(cornerRadius: 28)
										.stroke(colorPalette.color(style: .buttonBorderPrimary), lineWidth: 2)
									
									HStack(spacing: 8) {
										if let leftIcon = detail.leftIcon {
											leftIcon
												.frame(
													width: 24,
													height: 24
												)
										}
										
										Text(detail.leftTitle ?? "")
											.font(fontSet.font(style: .btnXL))
											.foregroundColor(colorPalette.color(style: .buttonTextPrimary))
									}
								}
							})
							.frame(maxWidth: .infinity)
						}
						
						if let actionRight = detail.rightAction {
							Button(action: {
								isShow = false
								actionRight()
							}, label: {
								ZStack {
									RoundedRectangle(cornerRadius: 28)
										.fill(colorPalette.color(style: detail.isUrgent ? .buttonBackgroundError : .buttonBackgroundPrimary))
									
									HStack(spacing: 8) {
										if let rightIcon = detail.rightIcon {
											rightIcon
												.frame(
													width: 24,
													height: 24
												)
										}
										
										Text(detail.rightTitle ?? "")
											.font(fontSet.font(style: .btnXL))
											.foregroundColor(colorPalette.color(style: .buttonTextPrimaryWhite))
									}
								}
							})
							.frame(maxWidth: .infinity)
						}
					}
					.frame(height: 56)
				}
			}
			.frame(maxWidth: .infinity)
			.padding(EdgeInsets(top: detail.alertType == .noButtonMessage ? 4 : 46, leading: 16, bottom: 24, trailing: detail.alertType == .noButtonMessage ? 4 : 16))
			.background(Color.white)
			.cornerRadius(10)
		}
		.padding(.horizontal, 27)
		.shadow(color: .black.opacity(0.05), radius: 12, x: 0, y: 4)
	}
}

