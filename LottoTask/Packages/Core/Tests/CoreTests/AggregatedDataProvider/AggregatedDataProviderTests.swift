//
//  AggregatedDataProviderTests.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import XCTest
@testable import Core

final class AggregatedDataProviderTests: XCTestCase {

	// MARK: - Helpers
	private func makeProvider(mainResponse mainJSON: Data, supplementaryResponse suppJSON: Data) async -> AggregatedDataProvider {
		let session = URLSession.mocked()
		URLProtocolMock.requestHandler = { req in
			let url = try XCTUnwrap(req.url)
			let path = url.path
			let resp = HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil)!

			if path.contains("/public/v1/drawinfo/aggregated/6aus49,eurojackpot") {
				return (resp, mainJSON)
			}
			if path.contains("/public/v1/drawinfo/aggregated/") {
				// supplementary endpoint (spiel77,super6 in any order)
				return (resp, suppJSON)
			}
			return (resp, Data())
		}
		let api = LotteryAPIClient(session: session)
		return AggregatedDataProvider(api: api)
	}

	// MARK: - Tests
	func testGetData_MapsMainAndSupplementaryCorrectly() async throws {
		let provider = await makeProvider(mainResponse: Fixtures.mainWithJackpots,
										  supplementaryResponse: Fixtures.supplementary)

		let data = try await provider.getData()
		XCTAssertEqual(data.items.count, 2)

		// 6aus49 item
		let six = try XCTUnwrap(data.items.first { $0.lottery == .sixOutOf49 })
		XCTAssertEqual(six.mainNumbers, [9,14,16,29,31,48])
		XCTAssertEqual(six.extraNumbers, [8])

		// Jackpot WC_1 = 18_000_000.00
		XCTAssertEqual(six.jackpot?.amount, Decimal(string: "18000000.00"))
		XCTAssertEqual(six.jackpot?.currency, "EUR")

		// Supplementary results filtered to Spiel77 & Super6 only
		let suppLots = Set(six.supplementaryResults.map { $0.lottery })
		XCTAssertEqual(suppLots, Set([.spiel77, .super6]))
		let s77 = try XCTUnwrap(six.supplementaryResults.first { $0.lottery == .spiel77 })
		XCTAssertEqual(s77.numbers, [4,5,8,0,7,0,3])
		let s6  = try XCTUnwrap(six.supplementaryResults.first { $0.lottery == .super6  })
		XCTAssertEqual(s6.numbers,  [7,0,4,8,6,5])

		// Eurojackpot item
		let ej = try XCTUnwrap(data.items.first { $0.lottery == .eurojackpot })
		XCTAssertEqual(ej.mainNumbers, [12,24,26,35,48])
		XCTAssertEqual(ej.extraNumbers, [1,2])
		XCTAssertEqual(ej.jackpot?.amount, Decimal(string: "18000000.00"))
		XCTAssertEqual(ej.jackpot?.currency, "EUR")
		XCTAssertTrue(ej.supplementaryResults.isEmpty)
	}

	func testGetData_NoSupplementaryStillWorks() async throws {
		let emptySupp = Data("[]".utf8)
		let provider = await makeProvider(mainResponse: Fixtures.mainWithJackpots,
										  supplementaryResponse: emptySupp)

		let data = try await provider.getData()
		let six = try XCTUnwrap(data.items.first { $0.lottery == .sixOutOf49 })
		XCTAssertTrue(six.supplementaryResults.isEmpty)
	}
}
