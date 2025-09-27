//
//  LottoTaskApp.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import SwiftUI

@main
struct LottoTaskApp: App {
	var body: some Scene {
		WindowGroup {
			NavigationStack {
				LotteriesListView()
			}
			.environment(\.locale, Locale(identifier: "de_DE"))
			.background(Color(.systemBackground))
		}
	}
}
