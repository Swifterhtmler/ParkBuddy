//
//  StepSlideView.swift
//  ParkBuddy
//

import SwiftUI

struct StepSlideView: View {
    let step: ParkingStep
    let stepNumber: Int
    let totalSteps: Int
    let accent: Color

    var body: some View {
        VStack(spacing: 28) {
            Spacer(minLength: 0)

            ZStack {
                Circle()
                    .fill(accent.opacity(0.18))
                    .frame(width: 120, height: 120)
                Image(systemName: step.symbolName)
                    .font(.system(size: 48, weight: .medium))
                    .foregroundStyle(accent)
                    .symbolRenderingMode(.hierarchical)
            }
            .accessibilityHidden(true)

            VStack(spacing: 16) {
                Text(step.title)
                    .font(AppTheme.stepTitleFont)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)

                Text(step.instruction)
                    .font(AppTheme.stepBodyFont)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(AppTheme.secondaryText)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, 28)

            Spacer(minLength: 0)
        }
        .padding(.vertical, 24)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Step \(stepNumber) of \(totalSteps). \(step.title). \(step.instruction)")
    }
}

#Preview {
    StepSlideView(
        step: ParkingGuideCatalog.parallel.steps[2],
        stepNumber: 3,
        totalSteps: 7,
        accent: .indigo
    )
    .background(AppTheme.background)
    .preferredColorScheme(.dark)
}
