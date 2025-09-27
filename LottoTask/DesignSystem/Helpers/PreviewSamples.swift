//
//  PreviewSamples.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation
import Core

extension LotteryCardViewModel {

	static var placeholders: [LotteryCardViewModel] {
		[sampleSixOutOf49, sampleEurojackpot]
	}

	static var sampleSixOutOf49: LotteryCardViewModel {
		.init(
			lottery: .sixOutOf49,
			jackpotText: "18 Mio. €",
			dateText: "Samstag, 27.09.2025",
			mainNumbers: [12, 24, 26, 35, 48, 56],
			extraNumbers: [14],
			supplementaries: [
				.init(lottery: .spiel77, value: "4 5 8 0 7 0 3"),
				.init(lottery: .super6, value: "7 0 4 8 6 5")
			]
		)
	}

	static var sampleEurojackpot: LotteryCardViewModel {
		.init(
			lottery: .eurojackpot,
			jackpotText: "14 Mio. €",
			dateText: "Samstag, 27.09.2025",
			mainNumbers: [12, 24, 26, 35, 48, 56],
			extraNumbers: [8, 14],
			supplementaries: []
		)
	}
}
