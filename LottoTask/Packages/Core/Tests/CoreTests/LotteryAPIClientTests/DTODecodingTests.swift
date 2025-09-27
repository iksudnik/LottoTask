//
//  DTODecodingTests.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import XCTest
@testable import Core

final class DTODecodingTests: XCTestCase {

	private func decoder() -> JSONDecoder {
		let dec = JSONDecoder()
		dec.dateDecodingStrategy = .custom { d in
			let c = try d.singleValueContainer()
			let s = try c.decode(String.self)
			let f = ISO8601DateFormatter()
			f.formatOptions = [.withInternetDateTime, .withColonSeparatorInTime, .withColonSeparatorInTimeZone]
			guard let date = f.date(from: s) else {
				throw DecodingError.dataCorruptedError(in: c, debugDescription: "Bad date \(s)")
			}
			return date
		}
		return dec
	}

	func testMainDecoding_FullData() throws {
		let main = try decoder().decode([MainLotteryResultsDTO].self, from: Fixtures.mainWithJackpots)
		XCTAssertEqual(main.count, 2)

		let six = try XCTUnwrap(main.first { $0.lottery == .sixOutOf49 })
		XCTAssertEqual(six.lastDraw?.drawResult?.numbers ?? [], [9,14,16,29,31,48])
		XCTAssertEqual(six.lastDraw?.drawResult?.superNumber, 8)
		XCTAssertEqual(six.nextDraw?.jackpot?.jackpots?["WC_1"], "18000000.00")

		let ej = try XCTUnwrap(main.first { $0.lottery == .eurojackpot })
		XCTAssertEqual(ej.lastDraw?.drawResult?.numbers ?? [], [12,24,26,35,48])
		XCTAssertEqual(ej.lastDraw?.drawResult?.euroNumbers ?? [], [1,2])
		XCTAssertEqual(ej.nextDraw?.jackpot?.jackpots?["WC_1"], "18000000.00")
		XCTAssertNotNil(ej.lastDraw?.drawDateUtc)
	}

	func testMainDecoding_SlimDataAndNoJackpotForSixOutOf49() throws {
		let main = try decoder().decode([MainLotteryResultsDTO].self, from: Fixtures.mainSixNoJackpotEjHas)
		let six = try XCTUnwrap(main.first { $0.lottery == .sixOutOf49 })
		XCTAssertNil(six.nextDraw?.jackpot) // no jackpot for sixOutOf49

		let ej = try XCTUnwrap(main.first { $0.lottery == .eurojackpot })
		XCTAssertEqual(ej.nextDraw?.jackpot?.jackpots?["WC_1"], "10000000.00")
	}

	func testSupplementaryDecoding_ParsesDigits() throws {
		let supp = try decoder().decode([SupplementaryLotteryResultsDTO].self, from: Fixtures.supplementary)
		let s77 = try XCTUnwrap(supp.first { $0.lottery == .spiel77 })
		let s6  = try XCTUnwrap(supp.first { $0.lottery == .super6  })
		XCTAssertEqual(s77.lastDraw?.numbers, [4,5,8,0,7,0,3])
		XCTAssertEqual(s6.lastDraw?.numbers,  [7,0,4,8,6,5])
	}
}
