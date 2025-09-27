//
//  Lotteries.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public enum MainLottery: String, Codable, Hashable {
	case sixOutOf49 = "6aus49"
	case eurojackpot = "eurojackpot"
}

public enum SupplementaryLottery: String, Codable, Hashable {
	case spiel77 = "spiel77"
	case super6  = "super6"
}
