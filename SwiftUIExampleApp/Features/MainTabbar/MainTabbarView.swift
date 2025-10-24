//
//  MainTabbarView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 1/9/2568 BE.
//

import SwiftUI

enum TabbarEnum: Int {
	case home = 0
	case favorite = 1
}

struct MainTabbarView: View {
	@AppStorage("selectedLanguage") private var language = LocalizationManager.shared.language
	@EnvironmentObject private var appManager: AppManager
	@StateObject var viewModel = MainTabbarViewModel()
	@Environment(\.safeAreaInsets) private var safeAreaInsets
	
	@State var tabbarMenu: [TabbarEnum] = [
		.home,
		.favorite
	]
	@State var selectTag: TabbarEnum = .home
	
	let fontSet = FontSet()
	let colorPalette = ColorPalette()
	private let barHeight: CGFloat = 80
	
	// MARK: - View
	var body: some View {
		VStack(
			spacing: -50
		) {
			Group {
				switch selectTag {
				case .home:
					HomeView()
				case .favorite:
					FavoriteView()
				}
			}
			.environmentObject(
				appManager
			)
			.frame(
				maxWidth: .infinity,
				maxHeight: .infinity
			)
			
			ZStack {
				HStack(
					spacing: 0
				) {
					Button {
						DispatchQueue.main.asyncAfter(
							deadline: .now()
						) {
							selectTag = tabbarMenu[0]
						}
					} label: {
						if selectTag == tabbarMenu[0] {
							Image(
								systemName: "house.fill"
							)
						} else {
							Image(
								systemName: "house"
							)
						}
					}
					.frame(
						maxWidth: .infinity
					)
					
					Button {
						DispatchQueue.main.asyncAfter(
							deadline: .now()
						) {
							selectTag = tabbarMenu[1]
						}
					} label: {
						if selectTag == tabbarMenu[1] {
							Image(
								systemName: "star.fill"
							)
						} else {
							Image(
								systemName: "star"
							)
						}
					}
					.frame(
						maxWidth: .infinity
					)
				}
				.padding(
					EdgeInsets(
						top: 15,
						leading: 0,
						bottom: 0,
						trailing: 0
					)
				)
			}
			.background(
				.white
			)
		}
	}
}

private struct SafeAreaInsetsKey: EnvironmentKey {
	static var defaultValue: EdgeInsets {
		(UIApplication.shared.windows.first(where: { $0.isKeyWindow })?.safeAreaInsets ?? .zero).insets
	}
}

extension EnvironmentValues {
	
	var safeAreaInsets: EdgeInsets {
		self[SafeAreaInsetsKey.self]
	}
}

private extension UIEdgeInsets {
	
	var insets: EdgeInsets {
		EdgeInsets(
			top: top,
			leading: left,
			bottom: bottom,
			trailing: right
		)
	}
}


