import SwiftUI

struct OnboardingIntroView: View {
    @EnvironmentObject var appState: AppState
    @State private var titleOpacity: Double = 0
    @State private var descriptionOpacity: Double = 0
    @State private var buttonOpacity: Double = 0
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 24) {
                    Text("Твой внешний якорь спокойствия и дисциплины.")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .opacity(titleOpacity)

                    descriptionText
                        .opacity(descriptionOpacity)
                }
                .padding(.horizontal, 32)

                Spacer()

                PrimaryButton(title: "Начать", isEnabled: true) {
                    appState.navigateToNext()
                }
                .opacity(buttonOpacity)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
            .safeAreaInset(edge: .top) { Color.clear.frame(height: 0) }
            .safeAreaInset(edge: .bottom) { Color.clear.frame(height: 0) }
        }
        .onAppear {
            if reduceMotion {
                titleOpacity = 1
                descriptionOpacity = 1
                buttonOpacity = 1
                return
            }
            withAnimation(.easeIn(duration: 1.0)) {
                titleOpacity = 1
            }
            withAnimation(.easeIn(duration: 1.0).delay(1.0)) {
                descriptionOpacity = 1
            }
            withAnimation(.easeIn(duration: 1.0).delay(3.0)) {
                buttonOpacity = 1
            }
        }
    }

    private var descriptionText: some View {
        VStack(spacing: 0) {
            (Text("Давай я начну помогать тебе ")
                .foregroundColor(.white.opacity(0.85))
            + Text("воздерживаться от лишнего залипания в соц. сетях")
                .bold()
                .foregroundColor(.white)
            + Text(", мессенджерах и играх.")
                .foregroundColor(.white.opacity(0.85)))
                .font(.body)
                .multilineTextAlignment(.center)
        }
    }
}
