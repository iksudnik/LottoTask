//
//  AggregatedDataProvider.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public protocol AggregatedDataProviderProtocol: Sendable {
	func getData() async throws -> LottoAggregatedData
}

public final class AggregatedDataProvider: AggregatedDataProviderProtocol {
    private let api: LotteryAPI

    public init(api: LotteryAPI = LotteryAPIClient()) {
        self.api = api
    }
    
    public func getData() async throws -> LottoAggregatedData {
		let allSupplementary = Array(MainLottery.allSupplementary)

		// load in parallel (avoid capturing `self` in async-let by copying the reference locally)
		let api = self.api
        async let mainAsync = api.fetchMain([.sixOutOf49, .eurojackpot])
		async let supplementaryAsync = api.fetchSupplementary(allSupplementary)
        let (main, supplementary) = try await (mainAsync, supplementaryAsync)

        var supplementaryResults = [SupplementaryResults]()
		supplementary.forEach {
			if let numbers = $0.lastDraw?.numbers, !numbers.isEmpty {
				supplementaryResults.append(.init(lottery: $0.lottery, numbers: numbers))
			}
		}
        
		let items: [LottoItem] = main.map {
			mapMain($0, supplementaryResults: supplementaryResults)
		}
        
        return LottoAggregatedData(items: items)
    }
}

// MARK: - Mapping

private extension AggregatedDataProvider {
	private func mapMain(
		_ dto: MainLotteryResultsDTO,
		supplementaryResults: [SupplementaryResults]
	) -> LottoItem {

		let lastDate = dto.lastDraw?.drawDateUtc
		let nextDate = dto.nextDraw?.drawDateUtc

		let (mainNumbers, extraNumbers) = numbers(for: dto)

		let jackpot = jackpot(from: dto)

		let filteredSupplementaryResults = supplementaryResults.filter {
			dto.lottery.supplementaryLotteries.contains($0.lottery)
		}

		return LottoItem(
			lottery: dto.lottery,
			lastDrawDate: lastDate,
			mainNumbers: mainNumbers,
			extraNumbers: extraNumbers,
			nextDrawDate: nextDate,
			jackpot: jackpot,
			supplementaryResults: filteredSupplementaryResults
		)
	}

	private typealias Numbers = (main: [Int], extra: [Int])

	private func numbers(for dto: MainLotteryResultsDTO) -> Numbers {
		guard let res = dto.lastDraw?.drawResult else { return ([], []) }
		switch dto.lottery {
			case .sixOutOf49:
				let main = res.numbers ?? []
				let extra = res.superNumber.map { [$0] } ?? []
				return (main, extra)
			case .eurojackpot:
				let main = res.numbers ?? []
				let extra = res.euroNumbers ?? []
				return (main, extra)
		}
	}

	private func jackpot(from dto: MainLotteryResultsDTO) -> Jackpot? {
		guard let jp = dto.nextDraw?.jackpot,
			  let currency = jp.currency ?? dto.lastDraw?.currency,
			  let maxAmount = jp.jackpots?.values.compactMap({ Decimal(string: $0) }).max()
		else { return nil }

		return .init(amount: maxAmount, currency: currency)
	}
}


private extension MainLottery {
	static var allSupplementary: Set<SupplementaryLottery> {
		Set(allCases.flatMap { $0.supplementaryLotteries })
	}

	var supplementaryLotteries: [SupplementaryLottery] {
		switch self {
			case .sixOutOf49: [.super6, .spiel77]
			case .eurojackpot: []
		}
	}
}
