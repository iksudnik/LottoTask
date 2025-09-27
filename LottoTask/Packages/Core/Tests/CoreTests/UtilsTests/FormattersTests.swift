//
//  FormattersTests.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import XCTest
@testable import Core

final class FormattersTests: XCTestCase {

	// MARK: - ISO8601 parsing

	func test_dateParsing_ISO8601_Z_and_Offset() {
		// Given two equivalent instants in different ISO8601 forms
		let zulu = "2025-09-24T16:25:00Z"
		let offset = "2025-09-24T18:25:00+02:00"

		// When
		let d1 = Formatters.date(from: zulu)
		let d2 = Formatters.date(from: offset)

		// Then
		XCTAssertNotNil(d1)
		XCTAssertNotNil(d2)
		XCTAssertEqual(d1, d2, "ISO8601 parser should treat Z and +02:00 forms as the same instant")
	}

	// MARK: - Full date formatting

	func test_fullDateString_deDE_fromISO() throws {
		let iso = "2025-09-27T17:25:00Z"
		let date = try XCTUnwrap(Formatters.date(from: iso))

		let result = Formatters.fullDateString(for: date)

		// Expectation for German full date
		XCTAssertEqual(result, "Samstag, 27. September 2025")
	}

	// MARK: - Currency formatting

	func test_jackpotString_EUR_deDE_NoFractions() {
		// Given
		let jackpot = Jackpot(amount: 18_000_000, currency: "EUR")

		// When
		let formatted = Formatters.jackpotString(for: jackpot)

		// Then
		XCTAssertNotNil(formatted)
		XCTAssertEqual(formatted, "18 Mio. €")
	}

	func test_jackpotString_RespectsCurrencyCode_USD_in_deDE() {
		// Given
		let jackpot = Jackpot(amount: 12_345, currency: "USD")

		// When
		let formatted = Formatters.jackpotString(for: jackpot)

		// Then
		XCTAssertNotNil(formatted)
		XCTAssertEqual(formatted, "12.345 $")
	}
}
