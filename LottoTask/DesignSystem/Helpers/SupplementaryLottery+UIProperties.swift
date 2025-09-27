//
//  SupplementaryLottery+UIProperties.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation
import Core

public extension SupplementaryLottery {
	var title: String {
		switch self {
			case .spiel77: String(localized: "Spiel 77")
			case .super6: String(localized: "Super 6")
		}
	}
}
