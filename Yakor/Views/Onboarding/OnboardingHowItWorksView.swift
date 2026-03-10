import SwiftUI

struct OnboardingHowItWorksView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentPage = 0
    @State private var showButton = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion

    private let blocks = [
        (title: "Программа", text: "Я выстраиваю для тебя постепенную систему снижения времени в соцсетях — без резких запретов и без вреда для работы, даже если она с ними связана."),
        (title: "Возврат в фокус", text: "Когда тебя потянет сорваться, я помогу остановиться и вернуться к важному — через ограничения, но с возможностью снять блок, если на это есть весомая причина или у тебя запланирован выходной."),
        (title: "Прогресс", text: "Ты будешь видеть свой ежедневный прогресс к более спокойному и собранному состоянию — в наглядной форме, с достижениями и ощущением движения вперёд.")
    ]

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            VStack(spacing: 24) {
                VStack(spacing: 12) {
                    Text("Главное – твоё желание")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("А я знаю как тебе комфортно помочь.")
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.white.opacity(0.9))

                    Text("Вот как я буду тебе помогать?")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.top, 4)
                }
                .multilineTextAlignment(.center)
                .padding(.top, 60)
                .padding(.horizontal, 24)

                Spacer()

                TabView(selection: $currentPage) {
                    ForEach(0..<blocks.count, id: \.self) { index in
                        blockCard(title: blocks[index].title, text: blocks[index].text)
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .frame(height: 280)
                .onChange(of: currentPage) { _, newValue in
                    if newValue == blocks.count - 1 {
                        withAnimation(.easeIn(duration: 0.5).delay(1.0)) {
                            showButton = true
                        }
                    }
                }

                HStack(spacing: 8) {
                    ForEach(0..<blocks.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentPage ? Color.white : Color.white.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .animation(.easeInOut(duration: 0.3), value: currentPage)
                    }
                }

                Spacer()

                if showButton {
                    PrimaryButton(title: "Далее", isEnabled: true) {
                        appState.navigateToNext()
                    }
                    .padding(.horizontal, 24)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }

                Spacer().frame(height: 40)
            }
        }
    }

    private func blockCard(title: String, text: String) -> some View {
        VStack(spacing: 16) {
            Text(title)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(text)
                .font(.body)
                .foregroundColor(.white.opacity(0.85))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
        )
        .padding(.horizontal, 32)
    }
}
