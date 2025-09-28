//
//  Formatters.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

public enum Formatters {

	private static let locale = Locale(identifier: "de_DE")

	nonisolated(unsafe) private static let iso8601DateFormatter: ISO8601DateFormatter = {
		let formatter = ISO8601DateFormatter()
		formatter.formatOptions = [.withInternetDateTime, .withColonSeparatorInTime, .withColonSeparatorInTimeZone]
		return formatter
	}()

	nonisolated(unsafe) private static let relativeDateFormatter: RelativeDateTimeFormatter = {
		let formatter = RelativeDateTimeFormatter()
		formatter.locale = locale
		formatter.unitsStyle = .short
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

	private static let shortDateFormatter: DateFormatter = {
		let formatter = DateFormatter()
		formatter.locale = locale
		formatter.timeZone = .autoupdatingCurrent
		formatter.dateFormat = "E, dd.MM.yyyy" // e.g. Fr., 26.09.2025
		return formatter
	}()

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

	public static func relativeDateString(for date: Date, relativeTo base: Date = Date()) -> String {
		return relativeDateFormatter.localizedString(for: date, relativeTo: base)
	}

	public static func jackpotShortString(for jackpot: Jackpot) -> String {
		let raw = jackpot.amount.formatted(
			.number
				.locale(locale)
				.notation(.compactName)
		)
		if raw.hasSuffix(".") { return String(raw.dropLast()) } // removes dot at the end if exists
		return raw
	}

	public static func shortDateString(for date: Date) -> String {
		return shortDateFormatter.string(from: date)
	}
}
