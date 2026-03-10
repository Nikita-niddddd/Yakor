import SwiftUI

struct OnboardingNextStepView: View {
    @EnvironmentObject var appState: AppState
    @State private var textOpacity: Double = 0
    @State private var buttonOpacity: Double = 0
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 20) {
                    Text("Если ты готов ступить на этот путь, давай уточним ещё несколько вопросов и начнём планировать твой завтрашний день.")
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)

                    Text("Это займёт меньше минуты.")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                }
                .opacity(textOpacity)
                .padding(.horizontal, 32)

                Spacer()

                PrimaryButton(title: "Продолжить", isEnabled: true) {
                    appState.navigateToNext()
                }
                .opacity(buttonOpacity)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            if reduceMotion {
                textOpacity = 1
                buttonOpacity = 1
                return
            }
            withAnimation(.easeIn(duration: 1.0)) {
                textOpacity = 1
            }
            withAnimation(.easeIn(duration: 0.8).delay(1.5)) {
                buttonOpacity = 1
            }
        }
    }
}
