//
//  CustomAlertModel.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import Foundation
import SwiftUI

enum customAlertType {
	case error
	case warning
	case success
	case message
	case noButtonMessage
}

struct customAlertModel {
	var alertType: customAlertType = .message
	var title: String?
	var detail: String?
	var isUrgent: Bool = false
	var leftIcon: Image?
	var leftTitle: String?
	var leftAction: (() -> Void)?
	var rightIcon: Image?
	var rightTitle: String?
	var rightAction: (() -> Void)?
	var doneAction: (() -> Void)?
}


