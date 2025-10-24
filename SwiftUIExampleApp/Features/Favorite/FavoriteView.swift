//
//  FavoriteView.swift
//  SwiftUIExampleApp
//
//  Created by noppakun.a on 2/9/2568 BE.
//

import SwiftUI

private enum Constants {
	static let favoriteList: String = "favoriteList"
}

struct FavoriteView: View {
	@EnvironmentObject private var appManager: AppManager
	@StateObject var viewModel = FavoriteViewModel()
	
	@State var favoriteList: [String] = []
	
//	init() {
//		getFavoriteList()
//	}
	
	var body: some View {
		ScrollView {
			VStack {
				LazyVStack {
					ForEach(
						favoriteList,
						id: \.self
					) { item in
						VStack {
							HStack {
								Text(
									item
								)
								.foregroundStyle(.black)
								
								Spacer()
							}
							
							Divider()
						}
					}
				}
			}
			.padding(
				.horizontal,
				16
			)
		}
		.navigationTitle(
			"Favorite"
		)
		.onAppear {
			getFavoriteList()
		}
	}
}

// MARK: - Functions
extension FavoriteView {
	func getFavoriteList() {
		self.favoriteList = []
		let tempFavoriteList = UserDefaults.standard.array(
			forKey: Constants.favoriteList
		)
		
		if let tempFavoriteList = tempFavoriteList as? Array<String> {
			self.favoriteList = tempFavoriteList
		}
	}
}

