import SwiftUI
import AVFoundation

struct WelcomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var displayedText = ""
    @State private var showCursor = true
    @State private var backgroundOffset: CGFloat = UIScreen.main.bounds.height
    @State private var audioPlayer: AVAudioPlayer?
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    private let fullText = "Привет"

    var body: some View {
        ZStack {
            Color(red: 0.93, green: 0.90, blue: 0.95)
                .ignoresSafeArea()

            AnimatedBackgroundView()
                .offset(y: backgroundOffset)
                .ignoresSafeArea()

            VStack {
                Spacer()

                HStack(spacing: 0) {
                    Text(displayedText)
                        .font(.system(size: 48, weight: .light, design: .default))
                        .foregroundColor(.white)

                    Rectangle()
                        .fill(Color.white)
                        .frame(width: 2, height: 48)
                        .opacity(showCursor ? 1 : 0)
                }

                Spacer()
            }
            .padding(.horizontal, 40)
        }
        .onAppear {
            startAnimation()
        }
    }

    private func startAnimation() {
        if reduceMotion {
            backgroundOffset = 0
            displayedText = fullText
            playSound()
            scheduleTransition()
            return
        }

        withAnimation(.easeOut(duration: 1.0)) {
            backgroundOffset = 0
        }

        startCursorBlink()

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            playSound()
            typeText()
        }
    }

    private func typeText() {
        let characters = Array(fullText)
        for (index, character) in characters.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.15) {
                displayedText += String(character)
                if index == characters.count - 1 {
                    scheduleTransition()
                }
            }
        }
    }

    private func startCursorBlink() {
        Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 0.1)) {
                showCursor.toggle()
            }
        }
    }

    private func playSound() {
        guard let url = Bundle.main.url(forResource: "KeyboardSound", withExtension: "mp3") else { return }
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.play()
        } catch {
            // Audio playback is optional
        }
    }

    private func scheduleTransition() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
            appState.navigateToNext()
        }
    }
}
