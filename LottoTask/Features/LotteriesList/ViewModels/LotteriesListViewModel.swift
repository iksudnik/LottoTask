//
//  LotteriesListViewModel.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//


import Foundation
import Observation
import Core
import Resources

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

	private var loadTask: Task<Void, Never>?

	init(provider: AggregatedDataProviderProtocol = AggregatedDataProvider()) {
		self.provider = provider
	}

	func load(force: Bool = false) {
		// avoid duplicate loads; allow force to cancel the current one
		if let currentTask = loadTask {
			if force {
				currentTask.cancel()
			} else {
				return
			}
		}

		state = .loading
		let provider = self.provider

		loadTask = Task { [weak self] in
			defer { self?.loadTask = nil }
			do {
				let data = try await provider.getData()
				let cards = data.toCardViewModels()

				try Task.checkCancellation()
				self?.state = .loaded(cards)
			} catch is CancellationError {
				// silently ignore: a new load has started
			} catch {
				self?.state = .failed(error.localizedDescription)
			}
		}
	}
}

private extension LottoAggregatedData {
	func toCardViewModels() -> [LotteryCardViewModel] {
		return items
			.compactMap { item in
				let jackpotText = item.jackpot.flatMap { Formatters.jackpotString(for: $0) }
									?? L10n.jackpotPending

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
