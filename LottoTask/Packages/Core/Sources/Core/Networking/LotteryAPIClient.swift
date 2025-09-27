//
//  DrawInfoAPIClient.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public final class LotteryAPIClient: LotteryAPI {
    private let baseURL = URL(string: "https://www.lotto24.de")!
    private let session: URLSession

    public init(session: URLSession = .shared) {
        self.session = session
    }

    public func fetchMain(_ lotteries: [MainLottery]) async throws -> [MainLotteryResultsDTO] {
		let path = "/public/v1/drawinfo/aggregated/\(lotteries.map(\.rawValue).joined(separator: ","))"
        return try await get(path)
    }

    public func fetchSupplementary(_ lotteries: [SupplementaryLottery]) async throws -> [SupplementaryLotteryResultsDTO] {
		let path = "/public/v1/drawinfo/aggregated/\(lotteries.map(\.rawValue).joined(separator: ","))"
        return try await get(path)
    }

    // MARK: - Generic logic

    private func get<T: Decodable>(_ path: String) async throws -> T {
        guard let url = URL(string: path, relativeTo: baseURL) else { throw APIError.invalidURL }

		var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 30

		let (data, response): (Data, URLResponse)
		do {
			(data, response) = try await session.data(for: request)
		} catch {
			throw APIError.requestFailed(underlying: error)
		}

        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw APIError.badStatus(code: (response as? HTTPURLResponse)?.statusCode ?? -1)
        }

        do {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .custom {
				let container = try $0.singleValueContainer()
                let dateString = try container.decode(String.self)
                let formatter = ISO8601DateFormatter()
                formatter.formatOptions = [.withInternetDateTime, .withColonSeparatorInTime, .withColonSeparatorInTimeZone]
                if let date = formatter.date(from: dateString) { return date }
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "Invalid date: \(dateString)")
            }
            return try decoder.decode(T.self, from: data)
        } catch {
            throw APIError.decodingFailed(underlying: error)
        }
    }
}
