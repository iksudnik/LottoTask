//
//  URLProtocolMock.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

final class URLProtocolMock: URLProtocol {
	// nonisolated just for test usage
	nonisolated(unsafe) static var requestHandler: ((URLRequest) throws -> (HTTPURLResponse, Data))?

	override class func canInit(with request: URLRequest) -> Bool { true }
	override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

	override func startLoading() {
		guard let handler = URLProtocolMock.requestHandler else { return }
		do {
			let (response, data) = try handler(request)
			client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
			client?.urlProtocol(self, didLoad: data)
			client?.urlProtocolDidFinishLoading(self)
		} catch {
			client?.urlProtocol(self, didFailWithError: error)
		}
	}

	override func stopLoading() {}
}

extension URLSession {
	static func mocked() -> URLSession {
		let config = URLSessionConfiguration.ephemeral
		config.protocolClasses = [URLProtocolMock.self]
		return URLSession(configuration: config)
	}
}
