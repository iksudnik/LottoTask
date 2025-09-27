//
//  SupplementaryLottery+UIProperties.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation
import Core
import Resources

public extension SupplementaryLottery {
	var title: String {
		switch self {
			case .spiel77: L10n.spiel77
			case .super6: L10n.super6
		}
	}
}
