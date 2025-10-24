//
//  SwiftUIExampleAppApp.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

@main
struct SwiftUIExampleAppApp: App {
	// สำหรับใช้งาน AppDelegate ใน Storyboard
	// ใช้ setup external library ต่าง ๆ ที่จะใช้ภายในแอพ
	@UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
	
	// ใช้สำหรับเรียกใช้งาน global variable
	@StateObject private var appManager = AppManager()
	
	var body: some Scene {
		WindowGroup {
			NavigationView {
				Group {
					switch appManager.currentRoot {
					case .launchScreenView:
						LaunchScreenView()
					case .mainTabbar:
						MainTabbarView()
					}
				}
				.environmentObject(appManager)
			}
			.navigationViewStyle(.stack)
		}
	}
}

class AppDelegate: NSObject, UIApplicationDelegate {
	func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
		return true
	}
}
