import SwiftUI

struct OnboardingGoalView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var onboardingState: OnboardingState
    @FocusState private var isCustomGoalFocused: Bool

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Зачем тебе Якорь?")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 60)

                    Text("Выбери цели к которым будем идти.")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))

                    VStack(spacing: 12) {
                        ForEach(UserGoal.allCases, id: \.self) { goal in
                            SelectableCard(
                                title: goal.displayName,
                                subtitle: goal.subtitle,
                                isSelected: onboardingState.selectedGoals.contains(goal)
                            ) {
                                if onboardingState.selectedGoals.contains(goal) {
                                    onboardingState.selectedGoals.remove(goal)
                                } else {
                                    onboardingState.selectedGoals.insert(goal)
                                }
                            }

                            if goal == .other && onboardingState.selectedGoals.contains(.other) {
                                TextField("Напиши свою цель...", text: $onboardingState.customGoalText)
                                    .textFieldStyle(.plain)
                                    .padding(14)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.white)
                                    )
                                    .foregroundColor(.black)
                                    .tint(.black)
                                    .autocorrectionDisabled(false)
                                    .focused($isCustomGoalFocused)
                                    .onAppear { isCustomGoalFocused = true }
                                    .onChange(of: onboardingState.customGoalText) { _, newValue in
                                        if newValue.count > 60 {
                                            onboardingState.customGoalText = String(newValue.prefix(60))
                                        }
                                    }
                                    .transition(.opacity.combined(with: .move(edge: .top)))
                                    .animation(.easeInOut(duration: 0.3), value: onboardingState.selectedGoals.contains(.other))
                            }
                        }
                    }

                    Spacer(minLength: 20)

                    PrimaryButton(
                        title: "Продолжить",
                        isEnabled: !onboardingState.selectedGoals.isEmpty
                    ) {
                        isCustomGoalFocused = false
                        appState.navigateToNext()
                    }
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, 24)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }
}
