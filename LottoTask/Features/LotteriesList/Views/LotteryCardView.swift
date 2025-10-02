//
//  LotteryCardView.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import SwiftUI
import Core
import DesignSystem
import Resources

struct LotteryCardView: View {
	let vm: LotteryCardViewModel

	var body: some View {
		VStack(spacing: 0) {
			topContent
				.padding(.bottom, -1) // hack to simply hide bottom content's top border
				.zIndex(1)
			bottomContent
		}
	}

	private var topContent: some View {
		VStack(alignment: .center, spacing: 0) {
			Image(vm.lottery.logo)
				.resizable()
				.scaledToFit()
				.frame(height: 20)
				.padding(.bottom, 12)

			Text(vm.jackpotText.uppercased())
				.font(.system(size: 18, weight: .bold).italic())
				.foregroundStyle(vm.lottery.backgroundColor)
				.padding(.horizontal, 6)
				.padding(.vertical, 0)
				.background {
					Rectangle()
						.fill(vm.lottery.mainColor)
				}
				.padding(.bottom, 6)

			Text(vm.lottery.chanceText)
				.font(.system(size: 12))
				.foregroundStyle(vm.lottery.mainColor)
				.padding(.bottom, 4)
		}
		.padding(.horizontal, 16)
		.padding(.vertical, 14)
		.frame(maxWidth: .infinity)
		.background(
			RoundedCorner(corners: [.topLeft, .topRight], radius: 16)
				.fill(Color(vm.lottery.backgroundColor))
		)
	}

	private var bottomContent: some View {
		HStack(spacing: 0) {
			VStack(alignment: .leading, spacing: 20) {
				drawDate

				if vm.hasResults {
					numbers

					supplementaries
				} else {
					noResultsText
				}
			}

			Spacer()
		}
		.padding(.horizontal, 16)
		.padding(.vertical, 12)
		.frame(maxWidth: .infinity)
		.background(
			RoundedCorner(corners: [.bottomLeft, .bottomRight], radius: 16)
				.fill(Color(.systemBackground))
				.overlay(
					RoundedCorner(corners: [.bottomLeft, .bottomRight], radius: 16)
						.strokeBorder(Color(.systemGray4), lineWidth: 1)
						.mask(
							Rectangle()
						)
				)
		)
	}

	private var drawDate: some View {
		Text(vm.dateText)
			.font(.system(size: 15))
			.foregroundStyle(.primary)
	}

	private var numbers: some View {
		NumbersView(
			mainNumbers: vm.mainNumbers,
			extraNumbers: vm.extraNumbers,
			mainLabel: vm.lottery.mainNumbersLabel,
			extraLabel: vm.lottery.extraNumbersLabel,
			showLabels: true
		)
	}

	private var supplementaries: some View {
		HStack(spacing: 40) {
			ForEach(vm.supplementaries) { item in
				HStack(spacing: 8) {
					Text(item.lottery.title)
						.font(.system(size: 12))
					Text(item.value)
						.font(.system(size: 12, weight: .semibold))
						.foregroundStyle(.primary)
				}
			}
		}
	}

	private var noResultsText: some View {
		Text(L10n.noResultsMessage)
			.font(.system(size: 12))
	}
}

#if DEBUG
#Preview {
	LotteryCardView(
		vm: LotteryCardViewModel.sampleSixOutOf49
	)
	.padding()
}
#endif
