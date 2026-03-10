import SwiftUI

struct AnimatedBackgroundView: View {
    @State private var animateGradient = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    var body: some View {
        ZStack {
            Image("BackgroundImage")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()

            LinearGradient(
                colors: [
                    Color(red: 0.95, green: 0.85, blue: 0.90).opacity(animateGradient ? 0.3 : 0.1),
                    Color(red: 0.85, green: 0.90, blue: 0.95).opacity(animateGradient ? 0.1 : 0.3),
                    Color(red: 0.90, green: 0.85, blue: 0.95).opacity(animateGradient ? 0.2 : 0.15),
                ],
                startPoint: animateGradient ? .topLeading : .bottomTrailing,
                endPoint: animateGradient ? .bottomTrailing : .topLeading
            )
            .ignoresSafeArea()
            .onAppear {
                guard !reduceMotion else { return }
                withAnimation(
                    .easeInOut(duration: 6.0)
                    .repeatForever(autoreverses: true)
                ) {
                    animateGradient.toggle()
                }
            }
        }
    }
}
