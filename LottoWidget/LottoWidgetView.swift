//
//  LottoWidgetView.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 28.09.2025.
//


import SwiftUI
import WidgetKit
import Core
import Resources
import DesignSystem

struct LottoWidgetView: View {
	let entry: LottoWidgetEntry

	var body: some View {
		ZStack {
			VStack(spacing: 0) {
				if let sixOutOf49 = entry.items.first(where: { $0.lottery == .sixOutOf49 }) {
					LotteryView(item: sixOutOf49)
						.overlay(Divider().foregroundStyle(.white.opacity(0.2)), alignment: .bottom)
				}
				if let eurojackpot = entry.items.first(where: { $0.lottery == .eurojackpot }) {
					LotteryView(item: eurojackpot)
				}
			}
			.redacted(reason: entry.isPlaceholder ? .placeholder : [])
		}
	}
}

// MARK: - Row

private struct LotteryView: View {
	let item: LottoItem

	var body: some View {
		HStack(alignment: .top, spacing: 0) {
			leftColumn

			VStack(alignment: .leading, spacing: 0) {
				header

				VStack(alignment: .leading) {
					dateText

					numbers
				}

				Spacer()

				footer
			}
			.padding(.leading, 12)
		}
		.frame(maxHeight: .infinity)
	}

	private var leftColumn: some View {
		VStack {
			Image(item.lottery.smallLogo)
				.resizable()
				.scaledToFit()
				.frame(width: 20)

			Spacer()
			if let jackpot = item.jackpot {
				let jackpotText = Formatters.jackpotShortString(for: jackpot)
				Text(jackpotText.uppercased())
					.font(.system(size: 10, weight: .bold).italic())
					.multilineTextAlignment(.center)
					.foregroundStyle(item.lottery.mainColor)
			}
		}
		.padding(.top, 12)
		.padding(.bottom, 10)
		.frame(width: 34)
		.frame(maxHeight: .infinity)
		.background(Assets.sixAus49Background)
	}

	private var header: some View {
		HStack(alignment: .firstTextBaseline) {
			Text(item.lottery.title)
				.font(.system(size: 12, weight: .semibold).italic())
				.foregroundStyle(.primary)
			Spacer()
			if !item.supplementaryResults.isEmpty {
				VStack(alignment: .trailing, spacing: 4) {
					ForEach(item.supplementaryResults, id: \.lottery) { sup in
						HStack(spacing: 8) {
							Text("\(sup.lottery.title):")
								.font(.system(size: 12))
								.foregroundStyle(.secondary)
							Text(sup.numbers.map(String.init).joined())
								.font(.system(size: 12, weight: .semibold))
								.foregroundStyle(.secondary)
						}
					}
				}
			}
		}
		.padding(.top, 16)
		.padding(.trailing, 12)
		.padding(.bottom, item.supplementaryResults.isEmpty ? 16 : 10)
	}

	@ViewBuilder
	private var dateText: some View {
		if let dateString = item.lastDrawDate.flatMap({ Formatters.shortDateString(for: $0) }) {
			Text(dateString)
				.font(.system(size: 12, weight: .semibold))
				.foregroundStyle(.secondary)
		}
	}

	@ViewBuilder
	private var numbers: some View {
		if !item.mainNumbers.isEmpty {
			NumbersView(
				mainNumbers: item.mainNumbers,
				extraNumbers: item.extraNumbers,
				mainLabel: "",
				extraLabel: "",
				showLabels: false
			)
		} else {
			Text(L10n.noMainNumbers)
				.font(.system(size: 14))
				.foregroundStyle(.primary)
				.padding(.horizontal, 12)
				.frame(height: 32)
				.background(
					Capsule().fill(Color(.systemGray4))
				)
		}
	}

	@ViewBuilder
	private var footer: some View {
		if let nextDrawDate = item.nextDrawDate {
			let relativeNextDraw = Formatters.relativeDateString(for: nextDrawDate)
			HStack(spacing: 0) {
				Spacer()

				Text(L10n.nextDraw)
					.font(.system(size: 10))
					.foregroundStyle(.secondary)
					.padding(.trailing, 12)

				Text(relativeNextDraw)
					.font(.system(size: 11, weight: .semibold))
					.foregroundStyle(item.lottery.mainColor)
					.padding(.vertical, 4)
					.frame(width: 90)
					.background {
						NextDrawResultsShape()
							.fill(Assets.sixAus49Background)
					}
			}

			.padding(.top, 2)
		}
	}
}

/// tried to reproduce the same Path as in design
private struct NextDrawResultsShape: Shape {
	func path(in rect: CGRect) -> Path {
		let w = rect.width
		let h = rect.height
		func P(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x * w, y: y * h) }

		var path = Path()
		path.move(to: P(0.07078313253012049, 0.45))

		path.addCurve(to: P(0.0030120481927710845, 0.99),
					  control1: P(0.056106325301204824, 0.599431),
					  control2: P(0.0286144578313253, 0.86))

		path.addLine(to: P(0.9969879518072289, 0.99))

		path.addLine(to: P(0.9969879518072289, 0.01))

		path.addCurve(to: P(0.1927710843373494, 0.010000100000000001),
					  control1: P(0.7309246987951807, 0.00666667),
					  control2: P(0.1980394578313253, 0.0062519))

		path.addCurve(to: P(0.11596385542168675, 0.145),
					  control1: P(0.1716867469879518, 0.025),
					  control2: P(0.13524096385542167, 0.065))

		path.addCurve(to: P(0.07078313253012049, 0.45),
					  control1: P(0.10271084337349398, 0.2),
					  control2: P(0.09337349397590361, 0.22))

		path.closeSubpath()
		return path
	}
}
