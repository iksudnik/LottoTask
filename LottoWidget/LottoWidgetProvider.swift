//
//  LottoWidgetProvider.swift
//  LottoTask
//
//  Created by Ilja Sudnik on 28.09.2025.
//

import WidgetKit
import Foundation
import Core

struct LottoWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> LottoWidgetEntry { .placeholder }

    func getSnapshot(in context: Context, completion: @escaping (LottoWidgetEntry) -> ()) {
        completion(.placeholder)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LottoWidgetEntry>) -> ()) {
        Task {
            do {
                let provider = AggregatedDataProvider()
                let data = try await provider.getData()
                // show only 2 lotteries
                let wanted: [MainLottery] = [.sixOutOf49, .eurojackpot]
                let items = data.items
                    .filter { wanted.contains($0.lottery) }
                    .sorted { lhs, rhs in
                        if lhs.lottery == .sixOutOf49 && rhs.lottery == .eurojackpot { return true }
                        if lhs.lottery == .eurojackpot && rhs.lottery == .sixOutOf49 { return false }
                        return (lhs.lastDrawDate ?? .distantPast) > (rhs.lastDrawDate ?? .distantPast)
                    }

                let entry = LottoWidgetEntry(date: Date(), items: items)
				// update every hour, but we can use here nearest date of the next draw as a reference
                let refresh = Calendar.current.date(byAdding: .hour, value: 1, to: Date()) ?? Date().addingTimeInterval(3600)
                completion(Timeline(entries: [entry], policy: .after(refresh)))
            } catch {
                // when error show placeholder and update in 15 min
                completion(Timeline(entries: [.placeholder], policy: .after(Date().addingTimeInterval(900))))
            }
        }
    }
}
