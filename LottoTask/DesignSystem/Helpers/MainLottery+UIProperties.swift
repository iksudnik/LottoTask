//
//  MainLottery+UIProperties.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Core
import SwiftUI

public extension MainLottery {
	var title: String {
		switch self {
			case .sixOutOf49: "LOTTO 6aus49"
			case .eurojackpot: "EUROJACKPOT"
		}
	}

	var chanceText: String {
		String(localized: "Chance 1:140 Mio.") // Just hardcoded for now
	}

	var mainNumbersLabel: String {
		String(localized: "Gewinnzahlen")
	}

	var extraNumbersLabel: String {
		switch self {
			case .sixOutOf49: String(localized: "Superzahl")
			case .eurojackpot: String(localized: "Eurozahlen")
		}
	}

	var logo: ImageResource {
		switch self {
			case .sixOutOf49: .sixAus49BigLogo
			case .eurojackpot: .eurojackpotBigLogo
		}
	}

	var mainColor: Color {
		switch self {
			case .sixOutOf49: Color(.sixAus49Main)
			case .eurojackpot: .black
		}
	}

	var backgroundColor: Color {
		switch self {
			case .sixOutOf49: Color(.sixAus49Background)
			case .eurojackpot: Color(.eurojackpotBackground)
		}
	}
}
