import SwiftUI

enum AppScreen {
    case launch
    case welcome
    case onboardingIntro
    case onboardingDistractions
    case onboardingGoal
    case onboardingHowItWorks
    case onboardingNextStep
    case onboardingWorkRelation
    case onboardingSchedule
    case onboardingSummary
    case main
}

class AppState: ObservableObject {
    @Published var currentScreen: AppScreen = .launch
    @AppStorage("hasCompletedOnboarding") var hasCompletedOnboarding: Bool = false
    @AppStorage("hasSeenWelcome") var hasSeenWelcome: Bool = false
    @AppStorage("hasSeenForestIntro") var hasSeenForestIntro: Bool = false

    func determineInitialScreen() {
        if hasCompletedOnboarding {
            currentScreen = .main
        } else if hasSeenWelcome {
            currentScreen = .onboardingIntro
        } else {
            currentScreen = .launch
        }
    }

    func navigateToNext() {
        withAnimation(.easeInOut(duration: 0.5)) {
            switch currentScreen {
            case .launch:
                if hasCompletedOnboarding {
                    currentScreen = .main
                } else {
                    currentScreen = .welcome
                }
            case .welcome:
                hasSeenWelcome = true
                currentScreen = .onboardingIntro
            case .onboardingIntro:
                currentScreen = .onboardingDistractions
            case .onboardingDistractions:
                currentScreen = .onboardingGoal
            case .onboardingGoal:
                currentScreen = .onboardingHowItWorks
            case .onboardingHowItWorks:
                currentScreen = .onboardingNextStep
            case .onboardingNextStep:
                currentScreen = .onboardingWorkRelation
            case .onboardingWorkRelation:
                currentScreen = .onboardingSchedule
            case .onboardingSchedule:
                currentScreen = .onboardingSummary
            case .onboardingSummary:
                hasCompletedOnboarding = true
                currentScreen = .main
            case .main:
                break
            }
        }
    }
}
