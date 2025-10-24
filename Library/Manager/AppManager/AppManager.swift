//
//  AppManager.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import Foundation

// ใช้สำหรับเก็บค่า global variable ต่าง ๆ สามารถเรียกใช้งานได้ทั้งแอพ
final class AppManager: ObservableObject {
	@Published var currentRoot: eAppRoots = .launchScreenView
}
