//
//  Formatters.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public enum Formatters {

	nonisolated(unsafe) private static let iso8601DateFormatter: ISO8601DateFormatter = {
		let formatter = ISO8601DateFormatter()
		formatter.formatOptions = [.withInternetDateTime, .withColonSeparatorInTime, .withColonSeparatorInTimeZone]
		return formatter
	}()

	private static let fullDateFormatter: DateFormatter = {
		let formatter = DateFormatter()
		formatter.locale = locale
		formatter.timeZone = .autoupdatingCurrent
		formatter.dateStyle = .full
		formatter.timeStyle = .none
		return formatter
	}()

	private static let locale = Locale(identifier: "de_DE")

	// MARK: - Public

	public static func date(from iso8601String: String) -> Date? {
		return iso8601DateFormatter.date(from: iso8601String)
	}

	public static func fullDateString(for date: Date) -> String {
		return fullDateFormatter.string(from: date)
	}

	public static func jackpotString(for jackpot: Jackpot) -> String? {
		return jackpot.amount.formatted(
			.currency(code: jackpot.currency)
			.locale(locale)
			.notation(.compactName))
	}
}
