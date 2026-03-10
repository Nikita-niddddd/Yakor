import SwiftUI

struct LaunchScreenView: View {
    @EnvironmentObject var appState: AppState
    @State private var logoOpacity: Double = 0
    @State private var logoScale: Double = 0.8

    var body: some View {
        ZStack {
            Color(red: 0.93, green: 0.90, blue: 0.95)
                .ignoresSafeArea()

            VStack {
                Spacer()

                Image(systemName: "anchor")
                    .font(.system(size: 64, weight: .light))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [
                                Color(red: 0.6, green: 0.5, blue: 0.8),
                                Color(red: 0.5, green: 0.7, blue: 0.9)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .opacity(logoOpacity)
                    .scaleEffect(logoScale)

                Spacer()
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                logoOpacity = 1
                logoScale = 1
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                appState.navigateToNext()
            }
        }
    }
}
