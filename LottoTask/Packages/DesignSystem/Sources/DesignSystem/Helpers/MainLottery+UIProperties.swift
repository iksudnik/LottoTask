//
//  MainLottery+UIProperties.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Core
import SwiftUI
import Resources

public extension MainLottery {
	var title: String {
		switch self {
			case .sixOutOf49: "LOTTO 6aus49"
			case .eurojackpot: "EUROJACKPOT"
		}
	}

	var chanceText: String {
		L10n.chance // Just hardcoded for now
	}

	var mainNumbersLabel: String {
		L10n.winningNumbers
	}

	var extraNumbersLabel: String {
		switch self {
			case .sixOutOf49: L10n.superNumber
			case .eurojackpot: L10n.euroNumbers
		}
	}

	var logo: ImageResource {
		switch self {
			case .sixOutOf49: Assets.sixAus49BigLogo
			case .eurojackpot: Assets.eurojackpotBigLogo
		}
	}

	var smallLogo: ImageResource {
		switch self {
			case .sixOutOf49: Assets.sixAus49SmallLogo
			case .eurojackpot: Assets.eurojackpotSmallLogo
		}
	}

	var mainColor: Color {
		switch self {
			case .sixOutOf49: Assets.sixAus49Main
			case .eurojackpot: Assets.eurojackpotMain
		}
	}

	var backgroundColor: Color {
		switch self {
			case .sixOutOf49: Assets.sixAus49Background
			case .eurojackpot: Assets.eurojackpotBackground
		}
	}
}
