//
//  ColorPalette.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

public enum ColorStyle {
	case color928961
	case color6E6D45
	case color575C33
	case color495128
	case buttonBackgroundError
	case buttonBackgroundPrimary
	case buttonBorderPrimary
	case buttonForegroundSecondary
	case buttonTextPrimary
	case buttonTextPrimaryWhite
	case textPrimary
	case textSecondaryDark
}

public struct ColorPalette {
	public init() {}
	
	public func color(style: ColorStyle) -> Color {
		switch style {
		case .color928961:
			return Color(hex: "928961")
		case .color6E6D45:
			return Color(hex: "6E6D45")
		case .color575C33:
			return Color(hex: "575C33")
		case .color495128:
			return Color(hex: "495128")
		case .buttonBackgroundError:
			return Color(hex: "F04438")
		case .buttonBackgroundPrimary:
			return Color(hex: "434B24")
		case .buttonBorderPrimary:
			return Color(hex: "434B24")
		case .buttonForegroundSecondary:
			return Color(hex: "BDA784")
		case .buttonTextPrimary:
			return Color(hex: "434B24")
		case .buttonTextPrimaryWhite:
			return Color(hex: "FFFFFF")
		case .textPrimary:
			return Color(hex: "434B24")
		case .textSecondaryDark:
			return Color(hex: "86775E")
		}
	}
}
