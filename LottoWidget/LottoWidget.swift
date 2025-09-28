//
//  LottoWidget.swift
//  LottoWidget
//
//  Created by Ilja Sudnik on 28.09.2025.
//

import WidgetKit
import SwiftUI
import Resources

struct LottoWidget: Widget {
	var body: some WidgetConfiguration {
		StaticConfiguration(kind: "LottoWidget", provider: LottoWidgetProvider()) { entry in
			LottoWidgetView(entry: entry)
				.containerBackground(Color(.systemBackground), for: .widget)
		}
		.configurationDisplayName(L10n.resultsTitle)
		.description(L10n.widgetDescription)
		.supportedFamilies([.systemLarge])
		.contentMarginsDisabled()
	}
}

#if DEBUG
#Preview(as: .systemLarge) {
	LottoWidget()
} timeline: {
	LottoWidgetEntry.placeholder
}
#endif
