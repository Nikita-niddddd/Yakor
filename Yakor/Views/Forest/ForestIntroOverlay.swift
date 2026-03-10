import SwiftUI

struct ForestIntroOverlay: View {
    @Binding var isShowing: Bool
    @State private var currentStep = 0

    private let steps = [
        ("Это твой лес спокойствия.", "Он будет расти вместе с твоим прогрессом."),
        ("Каждое спокойное утро, выполненный день и возвращение в фокус помогают лесу развиваться.", ""),
        ("Открывай достижения, улучшай лес и наблюдай, как меняется твой мир вместе с тобой.", "")
    ]

    var body: some View {
        ZStack {
            Color.black.opacity(0.5)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                VStack(spacing: 12) {
                    Text(steps[currentStep].0)
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    if !steps[currentStep].1.isEmpty {
                        Text(steps[currentStep].1)
                            .font(.body)
                            .foregroundColor(.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                    }
                }
                .padding(.horizontal, 32)
                .animation(.easeInOut(duration: 0.3), value: currentStep)

                HStack(spacing: 8) {
                    ForEach(0..<steps.count, id: \.self) { i in
                        Circle()
                            .fill(i == currentStep ? Color.white : Color.white.opacity(0.3))
                            .frame(width: 8, height: 8)
                    }
                }

                Button {
                    if currentStep < steps.count - 1 {
                        currentStep += 1
                    } else {
                        withAnimation {
                            isShowing = false
                        }
                    }
                } label: {
                    Text(currentStep < steps.count - 1 ? "Далее" : "Понятно")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.accentColor)
                        )
                }
                .padding(.horizontal, 24)

                Spacer().frame(height: 60)
            }
        }
    }
}
