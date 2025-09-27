//
//  SupplementaryLotteryResultsDTO.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public struct SupplementaryLotteryResultsDTO: Decodable, Hashable {
	public let lottery: SupplementaryLottery
	public let lastDraw: SupplementaryLastDrawDTO?
}

public struct SupplementaryLastDrawDTO: Decodable, Hashable {
	public let numbers: [Int]

	private enum CodingKeys: String, CodingKey {
		case drawResult
	}

	private enum DrawResultKeys: String, CodingKey {
		case number
	}

	public init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		if let drawResult = try? container.nestedContainer(keyedBy: DrawResultKeys.self, forKey: .drawResult),
		   let numbersString = try drawResult.decodeIfPresent(String.self, forKey: .number) {
			self.numbers = numbersString.compactMap { Int(String($0)) }
		} else {
			self.numbers = []
		}
	}
}
