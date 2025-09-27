//
//  LotteryCardViewModel.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//


import Foundation
import Core

struct Supplementary: Identifiable, Hashable {
	var id: SupplementaryLottery { lottery }

	let lottery: SupplementaryLottery
    let value: String
}

struct LotteryCardViewModel: Identifiable, Equatable {
	var id: MainLottery { lottery }

	let lottery: MainLottery
    let jackpotText: String
    let dateText: String

    let mainNumbers: [Int]
	let extraNumbers: [Int]
    let supplementaries: [Supplementary]

	var hasResults: Bool {
		!mainNumbers.isEmpty
	}
}
