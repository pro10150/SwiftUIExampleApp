//
//  FontSet.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

private enum Constants {
	static let largerTextTypePrefKey = "DefaultLargerTextType"
	static let defaultLargerTextType: LargerTextType = .normal
	static let defaultFontConfig = FontConfig(
		fontName: Theme.ThemeFont.fontRegularName,
		fontSizeSmall: 15.0,
		fontSizeNormal: 15.0,
		fontSizeLarge: 15.0
	)
	static let standardScreenWidth: CGFloat = 393
}

public enum LargerTextType: String {
	case small = "small"
	case normal = "normal"
	case large = "large"
}

public struct Theme {
	public struct ThemeFont {
		static let fontRegularName = "NotoSansThai-Regular"
		static let fontBoldName = "NotoSansThai-Bold"
		static let fontSemiBoldName = "NotoSansThai-SemiBold"
		static let fontMediumName = "NotoSansThai-Medium"
		static let fontThinName = "NotoSansThai-Thin"
		static let fontLightName = "NotoSansThai-Light"
		static let fontExtraLightName = "NotoSansThai-ExtraLight"
		static let fontExtraBoldName = "NotoSansThai-ExtraBold"

		static let size8: CGFloat = 8.0
		static let size9: CGFloat = 9.0
		static let size10: CGFloat = 10.0
		static let size11: CGFloat = 11.0
		static let size12: CGFloat = 12.0
		static let size13: CGFloat = 13.0
		static let size14: CGFloat = 14.0
		static let size15: CGFloat = 15.0
		static let size16: CGFloat = 16.0
		static let size17: CGFloat = 17.0
		static let size18: CGFloat = 18.0
		static let size19: CGFloat = 19.0
		static let size20: CGFloat = 20.0
		static let size21: CGFloat = 21.0
		static let size22: CGFloat = 22.0
		static let size23: CGFloat = 23.0
		static let size24: CGFloat = 24.0
		static let size25: CGFloat = 25.0
		static let size26: CGFloat = 26.0
		static let size27: CGFloat = 27.0
		static let size28: CGFloat = 28.0
		static let size29: CGFloat = 29.0
		static let size30: CGFloat = 30.0
		static let size31: CGFloat = 31.0
		static let size32: CGFloat = 32.0
		static let size33: CGFloat = 33.0
		static let size34: CGFloat = 34.0
		static let size35: CGFloat = 35.0
		static let size36: CGFloat = 36.0
		static let size37: CGFloat = 37.0
		static let size38: CGFloat = 38.0
		static let size39: CGFloat = 39.0
		static let size40: CGFloat = 40.0
		static let size41: CGFloat = 41.0
		static let size42: CGFloat = 42.0
		static let size43: CGFloat = 43.0
		static let size44: CGFloat = 44.0
		static let size45: CGFloat = 45.0
		static let size46: CGFloat = 46.0
		static let size47: CGFloat = 47.0
		static let size48: CGFloat = 48.0
	}
}

public struct FontSet {
	public init() {}
	
	public func font(style: FontStyle) -> Font {
		let fontConfig = style.fontConfig
		let fontName: String = fontConfig.fontName
		let fontSize: CGFloat = fontConfig.getFontSize()
		return font(name: fontName, size: fontSize)
	}
		
	public func font(name: String, size: CGFloat) -> Font {
		return Font(UIFont(name: name, size: size) ?? UIFont.systemFont(ofSize: size))
	}
	
	public func fontUIKit(name: String, size: CGFloat) -> UIFont {
		return UIFont(name: name, size: size) ?? UIFont.systemFont(ofSize: size)
	}
	
	public func fontUIKit(style: FontStyle) -> UIFont {
		let uiKitFontConfig = UIKitFontConfig()
		switch style {
		case .display2XLRegular:
			return uiKitFontConfig.display2XLRegular
		case .displayXLRegular:
			return uiKitFontConfig.displayXLRegular
		case .displayLGRegular:
			return uiKitFontConfig.displayLGRegular
		case .displayMDRegular:
			return uiKitFontConfig.displayMDRegular
		case .displaySMRegular:
			return uiKitFontConfig.displaySMRegular
		case .displayXSRegular:
			return uiKitFontConfig.displayXSRegular
		case .textXLRegular:
			return uiKitFontConfig.textXLRegular
		case .textLGRegular:
			return uiKitFontConfig.textLGRegular
		case .textMDRegular:
			return uiKitFontConfig.textMDRegular
		case .textSMRegular:
			return uiKitFontConfig.textSMRegular
		case .textXSRegular:
			return uiKitFontConfig.textXSRegular
		case .text2XSRegular:
			return uiKitFontConfig.text2XSRegular
		case .text3XSRegular:
			return uiKitFontConfig.text3XSRegular
		case .text4XSRegular:
			return uiKitFontConfig.text4XSRegular
		case .textCompactXLRegular:
			return uiKitFontConfig.textCompactXLRegular
		case .textCompactLGRegular:
			return uiKitFontConfig.textCompactLGRegular
		case .textCompactMDRegular:
			return uiKitFontConfig.textCompactMDRegular
		case .textCompactSMRegular:
			return uiKitFontConfig.textCompactSMRegular
		case .textCompactXSRegular:
			return uiKitFontConfig.textCompactXSRegular
		case .textCompact2XSRegular:
			return uiKitFontConfig.textCompact2XSRegular
		case .textCompact3XSRegular:
			return uiKitFontConfig.textCompact3XSRegular
		case .display2XLBold:
			return uiKitFontConfig.display2XLBold
		case .displayXLBold:
			return uiKitFontConfig.displayXLBold
		case .displayLGBold:
			return uiKitFontConfig.displayLGBold
		case .displayMDBold:
			return uiKitFontConfig.displayMDBold
		case .displaySMBold:
			return uiKitFontConfig.displaySMBold
		case .displayXSBold:
			return uiKitFontConfig.displayXSBold
		case .textXLBold:
			return uiKitFontConfig.textXLBold
		case .textLGBold:
			return uiKitFontConfig.textLGBold
		case .textMDBold:
			return uiKitFontConfig.textMDBold
		case .textSMBold:
			return uiKitFontConfig.textSMBold
		case .textXSBold:
			return uiKitFontConfig.textXSBold
		case .text2XSBold:
			return uiKitFontConfig.text2XSBold
		case .text3XSBold:
			return uiKitFontConfig.text3XSBold
		case .text4XSBold:
			return uiKitFontConfig.text4XSBold
		case .textCompactXLBold:
			return uiKitFontConfig.textCompactXLBold
		case .textCompactLGBold:
			return uiKitFontConfig.textCompactLGBold
		case .textCompactMDBold:
			return uiKitFontConfig.textCompactMDBold
		case .textCompactSMBold:
			return uiKitFontConfig.textCompactSMBold
		case .textCompactXSBold:
			return uiKitFontConfig.textCompactXSBold
		case .textCompact2XSBold:
			return uiKitFontConfig.textCompact2XSBold
		case .textCompact3XSBold:
			return uiKitFontConfig.textCompact3XSBold
		case .btnXL:
			return uiKitFontConfig.btnXL
		case .btnLG:
			return uiKitFontConfig.btnLG
		case .btnMD:
			return uiKitFontConfig.btnMD
		case .btnSM:
			return uiKitFontConfig.btnSM
		case .btnXS:
			return uiKitFontConfig.btnXS
		case .LabelMd:
			return uiKitFontConfig.LabelMd
		case .LabelSM:
			return uiKitFontConfig.LabelSM
		case .LabelXS:
			return uiKitFontConfig.LabelXS
		case .Label2XS:
			return uiKitFontConfig.Label2XS
		case .tagMD:
			return uiKitFontConfig.tagMD
		case .tagSM:
			return uiKitFontConfig.tagSM
		case .tagXS:
			return uiKitFontConfig.tagXS
		case .tag2XS:
			return uiKitFontConfig.tag2XS
		case .inputMD:
			return uiKitFontConfig.inputMD
		case .inputSM:
			return uiKitFontConfig.inputSM
		case .inputXS:
			return uiKitFontConfig.inputXS
		case .areaMD:
			return uiKitFontConfig.areaMD
		case .areaSM:
			return uiKitFontConfig.areaSM
		case .areaXS:
			return uiKitFontConfig.areaXS
		case .tableSub:
			return uiKitFontConfig.tableSub
		case .tableTitle:
			return uiKitFontConfig.tableTitle
		case .calendarCellRegular:
			return uiKitFontConfig.calendarCellRegular
		case .calendarCellBold:
			return uiKitFontConfig.calendarCellBold
		}
	}
	
	public static func setLargerTextType(largerTextType: LargerTextType) {
		let userDef = UserDefaults.standard
		userDef.set(largerTextType.rawValue, forKey: Constants.largerTextTypePrefKey)
		userDef.synchronize()
	}
	
	public static func getLargerTextType() -> LargerTextType {
		let deviceWidth = UIScreen.main.bounds.width
		var largerTextType: LargerTextType
		if deviceWidth == Constants.standardScreenWidth {
			largerTextType = .normal
		} else if deviceWidth < Constants.standardScreenWidth {
			largerTextType = .small
		} else {
			largerTextType = .large
		}
		
		self.setLargerTextType(largerTextType: largerTextType)
		return largerTextType
	}
}

struct UIKitFontConfig {
	var display2XLRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 72)}
	var displayXLRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 60)}
	var displayLGRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 48)}
	var displayMDRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 36)}
	var displaySMRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 30)}
	var displayXSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 24)}
	var textXLRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 20)}
	var textLGRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 18)}
	var textMDRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 16)}
	var textSMRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 14)}
	var textXSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 12)}
	var text2XSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 10)}
	var text3XSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 8)}
	var text4XSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 6)}
	var textCompactXLRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 20)}
	var textCompactLGRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 18)}
	var textCompactMDRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 16)}
	var textCompactSMRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 14)}
	var textCompactXSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 12)}
	var textCompact2XSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 10)}
	var textCompact3XSRegular: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 8)}
	var display2XLBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 70)}
	var displayXLBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 60)}
	var displayLGBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 48)}
	var displayMDBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 36)}
	var displaySMBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 30)}
	var displayXSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 24)}
	var textXLBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 20)}
	var textLGBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 18)}
	var textMDBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 16)}
	var textSMBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 14)}
	var textXSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 12)}
	var text2XSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 10)}
	var text3XSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 8)}
	var text4XSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 6)}
	var textCompactXLBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 20)}
	var textCompactLGBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 18)}
	var textCompactMDBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 16)}
	var textCompactSMBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 14)}
	var textCompactXSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 12)}
	var textCompact2XSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 10)}
	var textCompact3XSBold: UIFont { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 8)}
	var btnXL: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 16)}
	var btnLG: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 14)}
	var btnMD: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 14)}
	var btnSM: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 12)}
	var btnXS: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 10)}
	var LabelMd: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 16)}
	var LabelSM: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 14)}
	var LabelXS: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 12)}
	var Label2XS: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 10)}
	var tagMD: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontMediumName, size: 16)}
	var tagSM: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontMediumName, size: 14)}
	var tagXS: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontMediumName, size: 12)}
	var tag2XS: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontMediumName, size: 10)}
	var inputMD: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 16)}
	var inputSM: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 14)}
	var inputXS: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 12)}
	var areaMD: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 16)}
	var areaSM: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 14)}
	var areaXS: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 12)}
	var tableSub: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontLightName, size: 16)}
	var tableTitle: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontLightName, size: 14)}
	var calendarCellRegular: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontRegularName, size: 14)}
	var calendarCellBold: UIFont  { FontSet().fontUIKit(name: Theme.ThemeFont.fontBoldName, size: 14)}
}

struct FontConfig {
	var fontName: String
	var fontSizeSmall: CGFloat
	var fontSizeNormal: CGFloat
	var fontSizeLarge: CGFloat
	
	func getFontSize() -> CGFloat {
		var fontSize: CGFloat = self.fontSizeNormal
		
		let largerTextType = FontSet.getLargerTextType()
		switch largerTextType {
		case .small:
			fontSize = self.fontSizeSmall
		case .normal:
			fontSize = self.fontSizeNormal
		case .large:
			fontSize = self.fontSizeLarge
		}
		
		return fontSize
	}
}

public enum FontStyle {
	case display2XLRegular
	case displayXLRegular
	case displayLGRegular
	case displayMDRegular
	case displaySMRegular
	case displayXSRegular
	case textXLRegular
	case textLGRegular
	case textMDRegular
	case textSMRegular
	case textXSRegular
	case text2XSRegular
	case text3XSRegular
	case text4XSRegular
	case textCompactXLRegular
	case textCompactLGRegular
	case textCompactMDRegular
	case textCompactSMRegular
	case textCompactXSRegular
	case textCompact2XSRegular
	case textCompact3XSRegular
	case display2XLBold
	case displayXLBold
	case displayLGBold
	case displayMDBold
	case displaySMBold
	case displayXSBold
	case textXLBold
	case textLGBold
	case textMDBold
	case textSMBold
	case textXSBold
	case text2XSBold
	case text3XSBold
	case text4XSBold
	case textCompactXLBold
	case textCompactLGBold
	case textCompactMDBold
	case textCompactSMBold
	case textCompactXSBold
	case textCompact2XSBold
	case textCompact3XSBold
	case btnXL
	case btnLG
	case btnMD
	case btnSM
	case btnXS
	case LabelMd
	case LabelSM
	case LabelXS
	case Label2XS
	case tagMD
	case tagSM
	case tagXS
	case tag2XS
	case inputMD
	case inputSM
	case inputXS
	case areaMD
	case areaSM
	case areaXS
	case tableSub
	case tableTitle
	case calendarCellRegular
	case calendarCellBold
	
	var fontConfig: FontConfig {
		var fontConfig = Constants.defaultFontConfig
		
		switch self {
		case .display2XLBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 70.0,
				fontSizeNormal: 72.0,
				fontSizeLarge: 74.0
			)
			
		case .display2XLRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 70,
				fontSizeNormal: 72,
				fontSizeLarge: 74
			)
			
		case .displayXLBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 58,
				fontSizeNormal: 60,
				fontSizeLarge: 62
			)
			
		case .displayXLRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 58,
				fontSizeNormal: 60,
				fontSizeLarge: 62
			)
			
		case .displayLGBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 46,
				fontSizeNormal: 48,
				fontSizeLarge: 50
			)
			
		case .displayLGRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 46,
				fontSizeNormal: 48,
				fontSizeLarge: 50
			)
			
		case .displayMDBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 24,
				fontSizeNormal: 36,
				fontSizeLarge: 38
			)
			
		case .displayMDRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 24,
				fontSizeNormal: 36,
				fontSizeLarge: 38
			)
			
		case .displaySMBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 28,
				fontSizeNormal: 30,
				fontSizeLarge: 32
			)
			
		case .displaySMRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 28,
				fontSizeNormal: 30,
				fontSizeLarge: 32
			)
			
		case .displayXSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 22,
				fontSizeNormal: 24,
				fontSizeLarge: 26
			)
			
		case .displayXSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 22,
				fontSizeNormal: 24,
				fontSizeLarge: 26
			)
			
		case .textXLBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 18,
				fontSizeNormal: 20,
				fontSizeLarge: 22
			)
			
		case .textXLRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 18,
				fontSizeNormal: 20,
				fontSizeLarge: 22
			)
			
		case .textLGBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 16,
				fontSizeNormal: 18,
				fontSizeLarge: 20
			)
			
		case .textLGRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 16,
				fontSizeNormal: 18,
				fontSizeLarge: 20
			)
			
		case .textMDBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
			
		case .textMDRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
			
		case .textSMBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
			
		case .textSMRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
			
		case .textXSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 16
			)
			
		case .textXSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 16
			)
			
		case .text2XSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 8,
				fontSizeNormal: 10,
				fontSizeLarge: 12
			)
			
		case .text2XSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 8,
				fontSizeNormal: 10,
				fontSizeLarge: 12
			)
			
		case .text3XSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 6,
				fontSizeNormal: 8,
				fontSizeLarge: 10
			)
			
		case .text3XSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 6,
				fontSizeNormal: 8,
				fontSizeLarge: 10
			)
			
		case .text4XSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 6,
				fontSizeNormal: 6,
				fontSizeLarge: 8
			)
			
		case .text4XSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 6,
				fontSizeNormal: 6,
				fontSizeLarge: 8
			)
			
		case .textCompactXLBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 18,
				fontSizeNormal: 20,
				fontSizeLarge: 22
			)
			
		case .textCompactXLRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 18,
				fontSizeNormal: 20,
				fontSizeLarge: 22
			)
			
		case .textCompactLGBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 16,
				fontSizeNormal: 18,
				fontSizeLarge: 20
			)
			
		case .textCompactLGRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 16,
				fontSizeNormal: 18,
				fontSizeLarge: 20
			)
			
		case .textCompactMDBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
			
		case .textCompactMDRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
			
		case .textCompactSMBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
			
		case .textCompactSMRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
			
		case .textCompactXSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 14
			)
			
		case .textCompactXSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 14
			)
			
		case .textCompact2XSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 8,
				fontSizeNormal: 10,
				fontSizeLarge: 12
			)
			
		case .textCompact2XSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 8,
				fontSizeNormal: 10,
				fontSizeLarge: 12
			)
			
		case .textCompact3XSBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 6,
				fontSizeNormal: 8,
				fontSizeLarge: 10
			)
			
		case .textCompact3XSRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 6,
				fontSizeNormal: 8,
				fontSizeLarge: 10
			)
			
		case .btnXL:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
		case .btnLG:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .btnMD:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .btnSM:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 14
			)
		case .btnXS:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 8,
				fontSizeNormal: 10,
				fontSizeLarge: 12
			)
		case .LabelMd:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
		case .LabelSM:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .LabelXS:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 14
			)
		case .Label2XS:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 8,
				fontSizeNormal: 10,
				fontSizeLarge: 12
			)
		case .tagMD:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontMediumName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
		case .tagSM:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontMediumName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .tagXS:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontMediumName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 14
			)
		case .tag2XS:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontMediumName,
				fontSizeSmall: 8,
				fontSizeNormal: 10,
				fontSizeLarge: 12
			)
		case .inputMD:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
		case .inputSM:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .inputXS:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 14
			)
		case .areaMD:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
		case .areaSM:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .areaXS:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 10,
				fontSizeNormal: 12,
				fontSizeLarge: 14
			)
		case .tableSub:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontLightName,
				fontSizeSmall: 14,
				fontSizeNormal: 16,
				fontSizeLarge: 18
			)
		case .tableTitle:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontLightName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .calendarCellRegular:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontRegularName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		case .calendarCellBold:
			fontConfig = FontConfig(
				fontName: Theme.ThemeFont.fontBoldName,
				fontSizeSmall: 12,
				fontSizeNormal: 14,
				fontSizeLarge: 16
			)
		}
		return fontConfig
	}
}


