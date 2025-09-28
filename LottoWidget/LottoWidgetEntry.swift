//
//  LottoWidgetEntry.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 28.09.2025.
//

import WidgetKit
import Foundation
import Core

struct LottoWidgetEntry: TimelineEntry {
	let date: Date
	let isPlaceholder: Bool
	let items: [LottoItem]
	
	init(date: Date, isPlaceholder: Bool = false, items: [LottoItem]) {
		self.date = date
		self.isPlaceholder = isPlaceholder
		self.items = items
	}
}

extension LottoWidgetEntry {
	static var placeholder: LottoWidgetEntry {
		let sixOutOf49 = LottoItem(
			lottery: .sixOutOf49,
			lastDrawDate: Date().addingTimeInterval(-2*24*3600),
			mainNumbers: [10,11,14,20,36,38],
			extraNumbers: [10],
			nextDrawDate: Date().addingTimeInterval(3*24*3600),
			jackpot: .init(amount: 18_000_000, currency: "EUR"),
			supplementaryResults: [
				.init(lottery: .super6,  numbers: [5,3,9,1,8,2]),
				.init(lottery: .spiel77, numbers: [8,5,3,4,1,5,2])
			]
		)
		let eurojackpot = LottoItem(
			lottery: .eurojackpot,
			lastDrawDate: Date().addingTimeInterval(-1*24*3600),
			mainNumbers: [12,24,26,35,48],
			extraNumbers: [14,16],
			nextDrawDate: Date().addingTimeInterval(2*24*3600),
			jackpot: .init(amount: 14_000_000, currency: "EUR"),
			supplementaryResults: []
		)
		return .init(
			date: Date(),
			isPlaceholder: true,
			items: [sixOutOf49, eurojackpot]
		)
	}
}
