//
//  AppTheme.swift
//  ParkBuddy
//

import SwiftUI

enum AppTheme {
    static let background = Color(red: 0.06, green: 0.07, blue: 0.10)
    static let card = Color(red: 0.11, green: 0.12, blue: 0.16)
    static let secondaryText = Color.white.opacity(0.65)
    static let safetyBanner = Color(red: 0.95, green: 0.55, blue: 0.15)

    static let stepTitleFont: Font = .system(size: 34, weight: .bold, design: .rounded)
    static let stepBodyFont: Font = .system(size: 22, weight: .medium, design: .rounded)
    static let cardTitleFont: Font = .system(size: 20, weight: .semibold, design: .rounded)
}
