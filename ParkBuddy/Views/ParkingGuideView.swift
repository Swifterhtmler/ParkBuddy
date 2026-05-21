//
//  ParkingGuideView.swift
//  ParkBuddy
//

import SwiftUI

struct ParkingGuideView: View {
    let guide: ParkingGuide
    @Environment(\.dismiss) private var dismiss
    @State private var currentStep = 0

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                TabView(selection: $currentStep) {
                    ForEach(Array(guide.steps.enumerated()), id: \.element.id) { index, step in
                        StepSlideView(
                            step: step,
                            stepNumber: index + 1,
                            totalSteps: guide.steps.count,
                            accent: guide.accent
                        )
                        .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut(duration: 0.25), value: currentStep)

                footer
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .onAppear { UIApplication.shared.isIdleTimerDisabled = true }
        .onDisappear { UIApplication.shared.isIdleTimerDisabled = false }
        .sensoryFeedback(.selection, trigger: currentStep)
    }

    private var header: some View {
        HStack(spacing: 12) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.title2.weight(.semibold))
                    .frame(width: 44, height: 44)
            }
            .accessibilityLabel("Back")

            VStack(alignment: .leading, spacing: 2) {
                Text(guide.title)
                    .font(.headline)
                Text("Step \(currentStep + 1) of \(guide.steps.count)")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
            }

            Spacer()

            Image(systemName: guide.symbolName)
                .font(.title2)
                .foregroundStyle(guide.accent)
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 4)
        .foregroundStyle(.white)
    }

    private var footer: some View {
        VStack(spacing: 16) {
            HStack(spacing: 8) {
                ForEach(0..<guide.steps.count, id: \.self) { index in
                    Capsule()
                        .fill(index == currentStep ? guide.accent : Color.white.opacity(0.25))
                        .frame(width: index == currentStep ? 28 : 8, height: 8)
                        .animation(.easeInOut(duration: 0.2), value: currentStep)
                }
            }
            .accessibilityLabel("Step \(currentStep + 1) of \(guide.steps.count)")

            HStack(spacing: 12) {
                Button {
                    if currentStep > 0 { currentStep -= 1 }
                } label: {
                    Label("Previous", systemImage: "chevron.left")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                }
                .buttonStyle(StepControlStyle(isEnabled: currentStep > 0, accent: guide.accent))
                .disabled(currentStep == 0)

                Button {
                    if currentStep < guide.steps.count - 1 {
                        currentStep += 1
                    } else {
                        dismiss()
                    }
                } label: {
                    Label(
                        currentStep < guide.steps.count - 1 ? "Next" : "Done",
                        systemImage: currentStep < guide.steps.count - 1 ? "chevron.right" : "checkmark"
                    )
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                }
                .buttonStyle(StepControlStyle(isEnabled: true, accent: guide.accent, filled: true))
            }
            .padding(.horizontal, 20)

            Text("Swipe left or right between steps")
                .font(.footnote)
                .foregroundStyle(AppTheme.secondaryText)
                .padding(.bottom, 8)
        }
        .padding(.top, 12)
        .background(AppTheme.card.opacity(0.6))
    }
}

private struct StepControlStyle: ButtonStyle {
    let isEnabled: Bool
    let accent: Color
    var filled: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(filled ? Color.black : .white)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(filled ? accent : Color.white.opacity(isEnabled ? 0.12 : 0.06))
            )
            .opacity(isEnabled ? 1 : 0.4)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
    }
}

#Preview {
    NavigationStack {
        ParkingGuideView(guide: ParkingGuideCatalog.reversePerpendicular)
    }
    .preferredColorScheme(.dark)
}
