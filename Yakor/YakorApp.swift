import SwiftUI

@main
struct YakorApp: App {
    @StateObject private var appState = AppState()
    @StateObject private var onboardingState = OnboardingState()
    @StateObject private var userProgress = UserProgress()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
                .environmentObject(onboardingState)
                .environmentObject(userProgress)
                .onAppear {
                    onboardingState.loadFromUserDefaults()
                    appState.determineInitialScreen()
                }
                .preferredColorScheme(.dark)
        }
    }
}
