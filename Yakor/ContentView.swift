import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var onboardingState: OnboardingState
    @EnvironmentObject var userProgress: UserProgress

    var body: some View {
        ZStack {
            switch appState.currentScreen {
            case .launch:
                LaunchScreenView()
                    .transition(.opacity)

            case .welcome:
                WelcomeView()
                    .transition(.opacity)

            case .onboardingIntro:
                OnboardingIntroView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .onboardingDistractions:
                OnboardingDistractionsView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .onboardingGoal:
                OnboardingGoalView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .onboardingHowItWorks:
                OnboardingHowItWorksView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .onboardingNextStep:
                OnboardingNextStepView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .onboardingWorkRelation:
                OnboardingWorkRelationView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .onboardingSchedule:
                OnboardingScheduleSetupView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .onboardingSummary:
                OnboardingSummaryView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))

            case .main:
                MainTabView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.5), value: appState.currentScreen)
    }
}

extension AppScreen: Equatable {}
