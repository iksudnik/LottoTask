//
//  NumbersView.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 27.09.2025.
//


import SwiftUI

public struct NumbersView: View {
	private let mainNumbers: [Int]
	private let extraNumbers: [Int]
	private let mainLabel: String
	private let extraLabel: String
	private let showLabels: Bool

	@State private var contentWidth: CGFloat = 0

	private let spacing: CGFloat = 4

	public init(
		mainNumbers: [Int],
		extraNumbers: [Int],
		mainLabel: String,
		extraLabel: String,
		showLabels: Bool = true
	) {
		self.mainNumbers = mainNumbers
		self.extraNumbers = extraNumbers
		self.mainLabel = mainLabel
		self.extraLabel = extraLabel
		self.showLabels = showLabels
	}

	public var body: some View {
		VStack(alignment: .leading, spacing: 6) {
			if showLabels {
				labels
			}

			HStack(spacing: 0) {
				ForEach(Array(mainNumbers.enumerated()), id: \.offset) { idx, value in
					NumberView(value: value)
						.padding(.trailing, idx == mainNumbers.count - 1 ? 0 : spacing)
				}

				if !extraNumbers.isEmpty {
					extraNumbersView
				}
			}
			.padding(.leading, 4)
			.padding(.trailing, extraNumbers.isEmpty ? spacing : 0)
			.padding(.vertical, extraNumbers.isEmpty ? spacing : 0)
			.background(
				Capsule()
					.fill(Color(.systemGray4))
			)
			.background(
				GeometryReader { proxy in
					Color.clear.preference(key: NumbersWidthKey.self, value: proxy.size.width)
				}
			)
			.onPreferenceChange(NumbersWidthKey.self) { width in
				self.contentWidth = width
			}
		}
	}
}

private struct NumbersWidthKey: PreferenceKey {
	static var defaultValue: CGFloat = 0
	static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
		value = max(value, nextValue())
	}
}

// MARK: - Subviews

private extension NumbersView {
	var labels: some View {
		HStack {
			Text(mainLabel)
				.font(.system(size: 12, weight: .semibold))
			Spacer(minLength: 0)
			if !extraLabel.isEmpty {
				Text(extraLabel)
					.font(.system(size: 12))
					.foregroundStyle(.secondary)
			}
		}
		.frame(width: contentWidth, alignment: .leading)
	}

	var extraNumbersView: some View {
		HStack(spacing: spacing) {
			ForEach(extraNumbers, id: \.self) { NumberView(value: $0) }
		}
		.padding(.horizontal, spacing)
		.padding(.vertical, spacing)
		.background(
			Capsule()
				.fill(Color(.systemGray))
		)
	}
}


private struct NumberView: View {
	let value: Int

	var body: some View {
		Text("\(value)")
			.font(.system(size: 14))
			.frame(width: 24, height: 24)
			.background(
				Circle()
					.fill(Color(.systemBackground))
			)
			.foregroundStyle(.primary)
	}
}

#if DEBUG
#Preview {
	NumbersView(
		mainNumbers: [12, 24, 26, 35, 48, 56],
		extraNumbers: [8, 14],
		mainLabel: "Gewinnzahlen",
		extraLabel: "Superzahl",
		showLabels: true
	)
}
#endif
