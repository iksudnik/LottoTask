//
//  LotteriesListView.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//


import SwiftUI

struct LotteriesListView: View {
	@State private var vm = LotteriesListViewModel()

	var body: some View {
		Group {
			switch vm.state {
				case .idle, .loading:
					placeholdersView

				case .failed:
					errorView

				case .loaded(let items):
					lotteriesList(items: items)
			}
		}
		.navigationTitle("Ziehungsergebnisse")
		.task { vm.load() }
	}
}

private extension LotteriesListView {
	var placeholdersView: some View {
		ScrollView {
			VStack(spacing: 12) {
				ForEach(LotteryCardViewModel.placeholders) { item in
					LotteryCardView(vm: item)
						.redacted(reason: .placeholder)
						.padding(.horizontal, 16)
				}
			}
			.padding(.top, 16)
		}
	}

	var errorView: some View {
		ContentUnavailableView {
			Label("Fehler", systemImage: "exclamationmark.triangle")
		} description: {
			Text("Da hat etwas nicht geklappt.\nBitte versuchen Sie es nochmal.")
		} actions: {
			Button("Seite erneut laden") {
				vm.load(force: true)
			}
			.buttonStyle(.borderedProminent)
		}
	}

	private func lotteriesList(items: [LotteryCardViewModel]) -> some View {
		ScrollView {
			LazyVStack(spacing: 16) {
				ForEach(items) { LotteryCardView(vm: $0) }
					.padding(.horizontal, 16)
			}
			.padding(.top, 16)
		}
		.refreshable { vm.load(force: true) }
	}
}
