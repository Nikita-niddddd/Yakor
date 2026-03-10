import SwiftUI

struct OnboardingDistractionsView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var onboardingState: OnboardingState

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Ответь на пару вопросов, чтоб я всё настроил под тебя.")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)

                        HStack(spacing: 4) {
                            Image(systemName: "clock")
                                .font(.subheadline)
                            Text("20 секунд.")
                                .font(.subheadline)
                        }
                        .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.top, 60)

                    Text("Что чаще всего уводит тебя не туда?")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Можно выбрать несколько вариантов.")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))

                    VStack(spacing: 12) {
                        ForEach(DistractionType.allCases, id: \.self) { distraction in
                            SelectableCard(
                                title: distraction.displayName,
                                isSelected: onboardingState.selectedDistractions.contains(distraction)
                            ) {
                                if onboardingState.selectedDistractions.contains(distraction) {
                                    onboardingState.selectedDistractions.remove(distraction)
                                } else {
                                    onboardingState.selectedDistractions.insert(distraction)
                                }
                            }
                        }
                    }

                    Spacer(minLength: 20)

                    PrimaryButton(
                        title: "Продолжить",
                        isEnabled: !onboardingState.selectedDistractions.isEmpty
                    ) {
                        appState.navigateToNext()
                    }
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, 24)
            }
        }
    }
}
