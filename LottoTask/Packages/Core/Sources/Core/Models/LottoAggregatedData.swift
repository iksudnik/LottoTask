//
//  LottoAggregatedData.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public struct LottoAggregatedData: Sendable, Equatable {
    public let items: [LottoItem]
    
    public init(items: [LottoItem]) {
        self.items = items
    }
}

public struct Jackpot: Sendable, Equatable {
	public let amount: Decimal
	public let currency: String

	public init(amount: Decimal, currency: String) {
		self.amount = amount
		self.currency = currency
	}
}

public struct SupplementaryResults: Sendable, Equatable {
	public let lottery: SupplementaryLottery
	public let numbers: [Int]

	public init(lottery: SupplementaryLottery, numbers: [Int]) {
		self.lottery = lottery
		self.numbers = numbers
	}
}

public struct LottoItem: Sendable, Equatable, Identifiable {
    public var id: MainLottery { lottery }

    public let lottery: MainLottery
    public let lastDrawDate: Date?
	public let nextDrawDate: Date?
    public let mainNumbers: [Int]
    public let extraNumbers: [Int] // [superNumber] or euroNumbers
	public let jackpot: Jackpot?
    public let supplementaryResults: [SupplementaryResults]

    public init(
        lottery: MainLottery,
        lastDrawDate: Date?,
        mainNumbers: [Int],
        extraNumbers: [Int],
        nextDrawDate: Date?,
		jackpot: Jackpot?,
		supplementaryResults: [SupplementaryResults]
    ) {
        self.lottery = lottery
        self.lastDrawDate = lastDrawDate
        self.mainNumbers = mainNumbers
        self.extraNumbers = extraNumbers
        self.nextDrawDate = nextDrawDate
        self.jackpot = jackpot
        self.supplementaryResults = supplementaryResults
    }
}
