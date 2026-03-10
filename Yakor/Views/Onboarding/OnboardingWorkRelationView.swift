import SwiftUI

struct OnboardingWorkRelationView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var onboardingState: OnboardingState

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Связана ли твоя работа с соцсетями и мессенджерами?")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 60)

                    Text("Это поможет мне правильно выстроить ограничения и не мешать тому, что тебе действительно нужно.")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))

                    VStack(spacing: 12) {
                        ForEach(SocialsForWork.allCases, id: \.self) { option in
                            SelectableCard(
                                title: option.displayName,
                                isSelected: onboardingState.socialsForWork == option
                            ) {
                                onboardingState.socialsForWork = option
                            }
                        }
                    }

                    Spacer(minLength: 40)

                    PrimaryButton(
                        title: "Продолжить",
                        isEnabled: onboardingState.socialsForWork != nil
                    ) {
                        appState.navigateToNext()
                    }
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, 24)
            }
        }
    }
}

extension SocialsForWork: CaseIterable {
    static var allCases: [SocialsForWork] = [.directlyRelated, .sometimesNeeded, .notRelated]
}
