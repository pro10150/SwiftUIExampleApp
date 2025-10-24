//
//  LocalizeManager.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import UIKit

public enum SelectedLanguage: String {
	case th = "th"
	case en = "en"
}

public class LocalizationManager {
	public static let shared = LocalizationManager()
	
	public var language: SelectedLanguage {
		get {
			guard let languageString = UserDefaults.standard.string(forKey: "selectedLanguage") else {
				saveLanguage(.th)
				return .th
			}
			return SelectedLanguage(rawValue: languageString) ?? .th
		} set {
			if newValue != language {
				saveLanguage(newValue)
			}
		}
	}
	
	private init() {}
	
	private func saveLanguage(_ language: SelectedLanguage) {
		UserDefaults.standard.setValue(language.rawValue, forKey: "selectedLanguage")
		UserDefaults.standard.set([language.rawValue], forKey: "AppleLanguages")
		UserDefaults.standard.synchronize()
	}
}

extension String {
	public func localized(_ language: SelectedLanguage) -> String {
		guard let path = Bundle.main.path(forResource: language.rawValue, ofType: "lproj"),
			  let bundle = Bundle(path: path) else {
			print("Failed to find path for language: \(language.rawValue)")
			return self
		}
		
		return NSLocalizedString(self, bundle: bundle, comment: "")
	}
}
