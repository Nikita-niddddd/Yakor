import SwiftUI

struct OnboardingSummaryView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var onboardingState: OnboardingState
    @State private var contentOpacity: Double = 0
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text("Твой план готов")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 60)

                    Text("Вот что мы настроили:")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))

                    // Distractions summary
                    summaryBlock(
                        title: "Ограничения",
                        items: onboardingState.selectedDistractions.map { $0.displayName }
                    )

                    // Goals summary
                    summaryBlock(
                        title: "Твои цели",
                        items: {
                            var goals = onboardingState.selectedGoals
                                .filter { $0 != .other }
                                .map { $0.displayName }
                            if onboardingState.selectedGoals.contains(.other) && !onboardingState.customGoalText.isEmpty {
                                goals.append(onboardingState.customGoalText)
                            }
                            return goals
                        }()
                    )

                    // Schedule summary
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Расписание")
                            .font(.headline)
                            .foregroundColor(.white)

                        if let scheduleType = onboardingState.scheduleType {
                            summaryRow("График:", scheduleType.displayName)
                        }

                        summaryRow("Утренний разблок (рабочие):", onboardingState.formattedWorkTime)

                        if onboardingState.softWeekendEnabled {
                            summaryRow("Утренний разблок (выходные):", onboardingState.formattedFreeTime)
                        }
                    }
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(.ultraThinMaterial.opacity(0.5))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
                            )
                    )

                    Text("Ограничения начнут действовать с завтрашнего дня.")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)

                    Spacer(minLength: 20)

                    PrimaryButton(title: "Начать", isEnabled: true) {
                        onboardingState.saveToUserDefaults()
                        appState.navigateToNext()
                    }
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, 24)
                .opacity(contentOpacity)
            }
        }
        .onAppear {
            if reduceMotion {
                contentOpacity = 1
                return
            }
            withAnimation(.easeIn(duration: 0.8)) {
                contentOpacity = 1
            }
        }
    }

    private func summaryBlock(title: String, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)

            ForEach(items, id: \.self) { item in
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.subheadline)
                        .foregroundColor(.accentColor)
                    Text(item)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.85))
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(.ultraThinMaterial.opacity(0.5))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
        )
    }

    private func summaryRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.7))
            Spacer()
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.white)
        }
    }
}
