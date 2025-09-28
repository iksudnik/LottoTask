//
//  L10n.swift
//  Resources
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

/// Usually I prefer using libraries like SwiftGen to generate types for resources
public enum L10n {
	public static var chance: String {
		String(localized: "Chance 1:140 Mio.")
	}
	public static var errorGenericMessage: String {
		String(localized: "Da hat etwas nicht geklappt.\nBitte versuchen Sie es nochmal.")
	}
	public static var noResultsMessage: String {
		String(localized: "Es liegen noch keine Ergebnisse vor")
	}
	public static var euroNumbers: String {
		String(localized: "Eurozahlen")
	}
	public static var errorTitle: String {
		String(localized: "Fehler")
	}
	public static var winningNumbers: String {
		String(localized: "Gewinnzahlen")
	}
	public static var jackpotPending: String {
		String(localized: "Jackpot wird ermittelt")
	}
	public static var retryButton: String {
		String(localized: "Seite erneut laden")
	}
	public static var spiel77: String {
		String(localized: "Spiel 77")
	}
	public static var super6: String {
		String(localized: "Super 6")
	}
	public static var superNumber: String {
		String(localized: "Superzahl")
	}
	public static var resultsTitle: String {
		String(localized: "Ziehungsergebnisse")
	}

	public static var nextDraw: String {
		String(localized: .nächsteZiehung)
	}

	public static var widgetDescription: String {
		String(localized: .letzteZahlenUndNächsteZiehung)
	}

	public static var noMainNumbers: String {
		String(localized: .zahlenWerdenErmittelt)
	}
}
