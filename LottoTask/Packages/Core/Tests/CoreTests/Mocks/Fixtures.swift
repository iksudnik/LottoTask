//
//  Fixtures.swift
//  Core
//
//  Created by Ilja Sudnik on 27.09.2025.
//

import Foundation

enum Fixtures {
	// full agreggated JSON for main lotteries
	static let mainWithJackpots = """
	[
	  {
		"lottery": "6aus49",
		"lastDraw": {
		  "drawIdentifier": "2025-09-24",
		  "lottery": "6aus49",
		  "drawDate": "2025-09-24T18:25:00+02:00",
		  "drawDateUtc": "2025-09-24T16:25:00Z",
		  "drawResult": {
			"numbers": [
			  9,
			  14,
			  16,
			  29,
			  31,
			  48
			],
			"superNumber": 8
		  },
		  "quotas": {
			"WC_1": "15652048.70",
			"WC_2": "2702890.30",
			"WC_3": "11345.00",
			"WC_4": "5245.00",
			"WC_5": "199.90",
			"WC_6": "61.80",
			"WC_7": "21.00",
			"WC_8": "12.20",
			"WC_9": "6.00"
		  },
		  "nonMonetaryQuotas": {},
		  "winners": {
			"WC_1": 0,
			"WC_2": 3,
			"WC_3": 38,
			"WC_4": 245,
			"WC_5": 1783,
			"WC_6": 13676,
			"WC_7": 34267,
			"WC_8": 278198,
			"WC_9": 265421
		  },
		  "totalStake": "23254418.40",
		  "currency": "EUR"
		},
		"nextDraw": {
		  "drawIdentifier": "2025-09-27",
		  "lottery": "6aus49",
		  "drawDate": "2025-09-27T19:25:00+02:00",
		  "drawDateUtc": "2025-09-27T17:25:00Z",
		  "timeZone": "Europe/Berlin",
		  "cutofftime": "2025-09-27T18:45:00+02:00",
		  "jackpot": {
			"drawIdentifier": "2025-09-27",
			"lottery": "6aus49",
			"drawDate": "2025-09-27T19:25:00+02:00",
			"currency": "EUR",
			"jackpots": {
			  "WC_1": "18000000.00",
			  "WC_2": "2000000.00"
			},
			"jackpotSupported": true
		  }
		},
		"draws": [
		  { "drawIdentifier": "2025-08-02", "lottery": "6aus49" },
		  { "drawIdentifier": "2025-08-06", "lottery": "6aus49" },
		  { "drawIdentifier": "2025-08-09", "lottery": "6aus49" }
		]
	  },
	  {
		"lottery": "eurojackpot",
		"lastDraw": {
		  "drawIdentifier": "2025-09-26",
		  "lottery": "eurojackpot",
		  "drawDate": "2025-09-26T21:00:00+03:00",
		  "drawDateUtc": "2025-09-26T18:00:00Z",
		  "drawResult": {
			"numbers": [12,24,26,35,48],
			"euroNumbers": [1,2]
		  },
		  "quotas": {
			"WC_1": "0.00",
			"WC_2": "629845.30",
			"WC_3": "118401.10",
			"WC_4": "4394.20",
			"WC_5": "312.00",
			"WC_6": "181.40",
			"WC_7": "94.70",
			"WC_8": "29.60",
			"WC_9": "19.20",
			"WC_10": "15.40",
			"WC_11": "14.70",
			"WC_12": "10.00"
		  },
		  "nonMonetaryQuotas": {},
		  "winners": {
			"WC_1": 0,
			"WC_2": 3,
			"WC_3": 9,
			"WC_4": 40,
			"WC_5": 704,
			"WC_6": 1332,
			"WC_7": 1856,
			"WC_8": 18887,
			"WC_9": 32477,
			"WC_10": 76841,
			"WC_11": 100254,
			"WC_12": 443095
		  },
		  "totalStake": "43942702.00",
		  "currency": "EUR"
		},
		"nextDraw": {
		  "drawIdentifier": "2025-09-30",
		  "lottery": "eurojackpot",
		  "drawDate": "2025-09-30T21:00:00+03:00",
		  "drawDateUtc": "2025-09-30T18:00:00Z",
		  "timeZone": "Europe/Helsinki",
		  "cutofftime": "2025-09-30T19:35:00+03:00",
		  "jackpot": {
			"drawIdentifier": "2025-09-30",
			"lottery": "eurojackpot",
			"drawDate": "2025-09-30T21:00:00+03:00",
			"currency": "EUR",
			"jackpots": {
			  "WC_1": "18000000.00",
			  "WC_2": "1000000.00"
			},
			"jackpotSupported": true
		  }
		},
		"draws": [
		  { "drawIdentifier": "2025-08-05", "lottery": "eurojackpot" },
		  { "drawIdentifier": "2025-08-08", "lottery": "eurojackpot" },
		  { "drawIdentifier": "2025-08-12", "lottery": "eurojackpot" }
		]
	  }
	]
	""".data(using: .utf8)!

	// simplified JSON for main lotteries without jackpot for "6aus49"
	static let mainSixNoJackpotEjHas = """
	[
	  {
		"lottery":"6aus49",
		"lastDraw":{"drawDateUtc":"2025-09-24T16:25:00Z","drawResult":{"numbers":[9,14,16,29,31,48],"superNumber":8},"currency":"EUR"},
		"nextDraw":{"drawDateUtc":"2025-09-27T17:25:00Z"}
	  },
	  {
		"lottery":"eurojackpot",
		"lastDraw":{"drawDateUtc":"2025-09-23T18:00:00Z","drawResult":{"numbers":[7,18,31,32,33],"euroNumbers":[10,11]},"currency":"EUR"},
		"nextDraw":{"jackpot":{"currency":"EUR","jackpots":{"WC_1":"10000000.00"},"jackpotSupported":true}}
	  }
	]
	""".data(using: .utf8)!

	// simplified JSON for supplementary lotteries
	static let supplementary = """
	[
	  { "lottery":"spiel77", "lastDraw": { "drawResult": { "number": "4580703" } } },
	  { "lottery":"super6",  "lastDraw": { "drawResult": { "number": "704865" } } }
	]
	""".data(using: .utf8)!

	static let invalidJSON = Data("{".utf8)
}
