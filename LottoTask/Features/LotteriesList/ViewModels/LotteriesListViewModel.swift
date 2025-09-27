//
//  LotteriesListViewModel.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//


import Foundation
import Observation
import Core

@Observable
final class LotteriesListViewModel {
	enum State: Equatable {
		case idle
		case loading
		case loaded([LotteryCardViewModel])
		case failed(String)
	}

	var state: State = .idle
	private let provider: AggregatedDataProviderProtocol

	init(provider: AggregatedDataProviderProtocol = AggregatedDataProvider()) {
		self.provider = provider
	}

	func load(force: Bool = false) {
		if !force, case .loaded = state { return }
		state = .loading
		let provider = self.provider

		Task { @MainActor in
			do {
				let data = try await provider.getData()
				let cards = map(data)
				state = .loaded(cards)
			} catch {
				state = .failed(error.localizedDescription)
			}
		}
	}

	private func map(_ data: LottoAggregatedData) -> [LotteryCardViewModel] {
		data.items
			.compactMap { item in
				let jackpotText = item.jackpot.flatMap { Formatters.jackpotString(for: $0) }
									?? String(localized: "Jackpot wird ermittelt")

				let dateText = item.lastDrawDate.map(Formatters.fullDateString(for:)) ?? "-"

				let supplementaries: [Supplementary] = item.supplementaryResults.map {
					.init(
						lottery: $0.lottery,
						value: $0.numbers.map(String.init).joined(separator: " ")
					)
				}

				return .init(
					lottery: item.lottery,
					jackpotText: jackpotText,
					dateText: dateText,
					mainNumbers: item.mainNumbers,
					extraNumbers: item.extraNumbers,
					supplementaries: supplementaries
				)
			}
	}
}
