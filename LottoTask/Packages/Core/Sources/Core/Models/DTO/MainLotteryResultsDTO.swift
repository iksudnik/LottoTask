//
//  MainLotteryResultsDTO.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public struct MainLotteryResultsDTO: Decodable, Hashable {
	public let lottery: MainLottery
	public let lastDraw: MainLastDrawDTO?
	public let nextDraw: MainNextDrawDTO?
}

public struct MainLastDrawDTO: Decodable, Hashable {
	public let drawDateUtc: Date?
	public let drawResult: MainDrawResultDTO?
	public let currency: String?
}

public struct MainNextDrawDTO: Decodable, Hashable {
	public let drawDateUtc: Date?
	public let jackpot: MainJackpotDTO?
}

public struct MainDrawResultDTO: Decodable, Hashable {
	public let numbers: [Int]?
	public let superNumber: Int?
	public let euroNumbers: [Int]?
}

public struct MainJackpotDTO: Decodable, Hashable {
	public let currency: String?
	public let jackpots: [String: String]?
	public let jackpotSupported: Bool
}
