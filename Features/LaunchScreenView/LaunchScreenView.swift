//
//  LaunchScreenView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

// Custom LaunchScreen สำหรับเวลาที่ต้องการให้ LaunchScreen มีมากกว่ารูป static
struct LaunchScreenView: View {
	@EnvironmentObject private var appManager: AppManager
	@StateObject var viewModel = LaunchScreenViewModel()
	
	let colorPalette = ColorPalette()
	let fontSet = FontSet()
	
	var body: some View {
		LinearGradient(
			stops: [
				Gradient.Stop(color: colorPalette.color(style: .color928961), location: 0.0),
				Gradient.Stop(color: colorPalette.color(style: .color6E6D45), location: 0.28),
				Gradient.Stop(color: colorPalette.color(style: .color575C33), location: 0.5),
				Gradient.Stop(color: colorPalette.color(style: .color495128), location: 0.81)
			],
			startPoint: .topLeading,
			endPoint: .bottomTrailing
		)
		.ignoresSafeArea()
		.onAppear() {
			DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
				appManager.currentRoot = .mainTabbar
			}
		}
	}
}
