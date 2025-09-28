# Lotto Task

## Overview
**Lotto Task** is an iOS application and widget that display the results of Germany’s main lotteries: **LOTTO 6aus49** and **Eurojackpot**, along with supplementary lotteries **Spiel 77** and **SUPER 6**. The app shows the latest draw results, upcoming draw dates, and jackpot amounts where available.

## Features
- Screen with a list of lotteries  
- Numbers displayed as “balls”, with a separate capsule for extra numbers (Superzahl / Eurozahlen)  
- Pull-to-refresh and skeleton placeholder while loading  
- Reliable date parsing from the API  
- Localization (String Catalog, safe access via `L10n`)  
- Widget (.systemLarge) with layout as in the reference design  
- Tests: networking/aggregation layer and formatters  

## Architecture
The project follows a **MVVM (Model-View-ViewModel)** architecture with a modular design:
- **Core** — models, DTOs, mappers, formatters, `AggregatedDataProvider`, API protocols  
- **DesignSystem** — shared UI views and helpers  
- **Resources** — assets, accessed via `Assets`, and localized strings, accessed via `L10n`  
- **App** — main lottery screen (SwiftUI)  
- **Widget** — WidgetKit extension for `.systemLarge`  

Technologies used:
- **Swift 6.2**  
- **SwiftUI**  
- **WidgetKit**  
- **Swift Concurrency (async/await)**  
- **Swift Package Manager**  
- **URLSession** + `Codable`  
- **String Catalog** with type-safe `L10n` enum  

## Getting Started

### Requirements
- Xcode 26+  
- iOS 18+ (Simulator or device)  

### Installation
1. Clone the repository  
2. Open the project in Xcode  
3. Build and run the application  

---

*Developed as a technical demonstration by Ilja Sudnik, 2025*  