import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var userProgress: UserProgress
    @EnvironmentObject var onboardingState: OnboardingState
    @EnvironmentObject var appState: AppState

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Главная")
                }

            ForestProgressView()
                .tabItem {
                    Image(systemName: "leaf.fill")
                    Text("Лес")
                }

            SettingsView()
                .tabItem {
                    Image(systemName: "gearshape.fill")
                    Text("Настройки")
                }
        }
        .tint(.accentColor)
        .onAppear {
            let appearance = UITabBarAppearance()
            appearance.configureWithTransparentBackground()
            appearance.backgroundEffect = UIBlurEffect(style: .systemUltraThinMaterialDark)
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
            UITabBar.appearance().unselectedItemTintColor = UIColor.white.withAlphaComponent(0.4)
        }
    }
}
