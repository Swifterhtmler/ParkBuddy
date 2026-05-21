//
//  ContentView.swift
//  ParkBuddy
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        header
                        safetyBanner
                        guideGrid
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AppTheme.background, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Image(systemName: "car.fill")
                    .font(.title)
                    .foregroundStyle(.blue)
                Text("ParkBuddy")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
            }
            Text("Swipe through each step at a glance. Use only when your vehicle is stopped.")
                .font(.subheadline)
                .foregroundStyle(AppTheme.secondaryText)
        }
        .padding(.top, 8)
        .foregroundStyle(.white)
    }

    private var safetyBanner: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.title3)
                .foregroundStyle(.black)
            VStack(alignment: .leading, spacing: 4) {
                Text("Park safely first")
                    .font(.headline)
                    .foregroundStyle(.black)
                Text("Only use this app when stopped with the parking brake on. Never interact while the vehicle is moving.")
                    .font(.subheadline)
                    .foregroundStyle(.black.opacity(0.85))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.safetyBanner, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var guideGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)], spacing: 14) {
            ForEach(ParkingGuideCatalog.all) { guide in
                NavigationLink(value: guide) {
                    GuideCard(guide: guide)
                }
                .buttonStyle(.plain)
            }
        }
        .navigationDestination(for: ParkingGuide.self) { guide in
            ParkingGuideView(guide: guide)
        }
    }
}

private struct GuideCard: View {
    let guide: ParkingGuide

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: guide.symbolName)
                .font(.system(size: 28))
                .foregroundStyle(guide.accent)
                .frame(width: 48, height: 48)
                .background(guide.accent.opacity(0.15), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(guide.title)
                    .font(AppTheme.cardTitleFont)
                    .foregroundStyle(.white)
                Text(guide.subtitle)
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 0)

            HStack {
                Text("\(guide.steps.count) steps")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(guide.accent)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.secondaryText)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 160, alignment: .topLeading)
        .background(AppTheme.card, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(guide.title). \(guide.subtitle). \(guide.steps.count) steps.")
        .accessibilityHint("Opens step-by-step guide")
    }
}

#Preview {
    ContentView()
}
