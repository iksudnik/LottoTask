//
//  API.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public enum APIError: Error, LocalizedError {
	case invalidURL
	case requestFailed(underlying: Error)
	case badStatus(code: Int)
	case decodingFailed(underlying: Error)
	
	public var errorDescription: String? {
		switch self {
			case .invalidURL: return "Invalid URL"
			case .requestFailed(let e): return "Request failed: \(e.localizedDescription)"
			case .badStatus(let code): return "Bad HTTP status: \(code)"
			case .decodingFailed(let e): return "Decoding failed: \(e.localizedDescription)"
		}
	}
}

public protocol LotteryAPI: Sendable {
	func fetchMain(_ lotteries: [MainLottery]) async throws -> [MainLotteryResultsDTO]
	func fetchSupplementary(_ lotteries: [SupplementaryLottery]) async throws -> [SupplementaryLotteryResultsDTO]
}
