//
//  LotteryAPIClientTests.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import XCTest
@testable import Core

final class LotteryAPIClientTests: XCTestCase {
	private func makeClient(responder: @escaping (URLRequest) throws -> (HTTPURLResponse, Data)) -> LotteryAPIClient {
		let session = URLSession.mocked()
		URLProtocolMock.requestHandler = responder
		return LotteryAPIClient(session: session)
	}
	
	func testFetchMain_Success() async throws {
		let client = makeClient { req in
			XCTAssertTrue(req.url?.absoluteString.contains("/aggregated/6aus49,eurojackpot") == true)
			let resp = HTTPURLResponse(url: req.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
			return (resp, Fixtures.mainWithJackpots)
		}
		
		let result = try await client.fetchMain([.sixOutOf49, .eurojackpot])
		XCTAssertEqual(result.count, 2)
		XCTAssertNotNil(result.first(where: { $0.lottery == .sixOutOf49 }))
	}
	
	func testFetchSupplementary_Success() async throws {
		let client = makeClient { req in
			XCTAssertTrue(req.url?.absoluteString.contains("/aggregated/spiel77,super6") == true)
			let resp = HTTPURLResponse(url: req.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
			return (resp, Fixtures.supplementary)
		}
		
		let result = try await client.fetchSupplementary([.spiel77, .super6])
		XCTAssertEqual(result.count, 2)
		XCTAssertEqual(result.first(where: { $0.lottery == .spiel77 })?.lastDraw?.numbers, [4,5,8,0,7,0,3])
	}
	
	func testFetch_BadStatus_MapsToAPIError() async {
		let client = makeClient { req in
			let resp = HTTPURLResponse(url: req.url!, statusCode: 503, httpVersion: nil, headerFields: nil)!
			return (resp, Data())
		}
		
		do {
			_ = try await client.fetchMain([.sixOutOf49])
			XCTFail("Expected error")
		} catch let APIError.badStatus(code) {
			XCTAssertEqual(code, 503)
		} catch {
			XCTFail("Wrong error: \(error)")
		}
	}
	
	func testFetch_InvalidJSON_MapsToDecodingFailed() async {
		let client = makeClient { req in
			let resp = HTTPURLResponse(url: req.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
			return (resp, Fixtures.invalidJSON)
		}
		
		do {
			_ = try await client.fetchMain([.sixOutOf49])
			XCTFail("Expected decoding error")
		} catch APIError.decodingFailed {
			// expected behaviour
		} catch {
			XCTFail("Wrong error: \(error)")
		}
	}
}
