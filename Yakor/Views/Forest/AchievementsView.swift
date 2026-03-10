import SwiftUI

struct AchievementsView: View {
    @EnvironmentObject var userProgress: UserProgress
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedBackgroundView()

                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(Achievement.all) { achievement in
                            let isUnlocked = userProgress.unlockedAchievements.contains(achievement.id)

                            HStack(spacing: 16) {
                                Image(systemName: achievement.icon)
                                    .font(.title2)
                                    .foregroundColor(isUnlocked ? .yellow : .gray.opacity(0.4))
                                    .frame(width: 44, height: 44)
                                    .background(
                                        Circle()
                                            .fill(isUnlocked ?
                                                  Color.yellow.opacity(0.15) :
                                                    Color.gray.opacity(0.1))
                                    )

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(achievement.title)
                                        .font(.headline)
                                        .foregroundColor(isUnlocked ? .white : .white.opacity(0.4))

                                    Text(achievement.description)
                                        .font(.subheadline)
                                        .foregroundColor(isUnlocked ? .white.opacity(0.7) : .white.opacity(0.3))
                                }

                                Spacer()

                                if isUnlocked {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(.ultraThinMaterial.opacity(isUnlocked ? 0.5 : 0.2))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(
                                                isUnlocked ? Color.yellow.opacity(0.2) : Color.white.opacity(0.1),
                                                lineWidth: 1
                                            )
                                    )
                            )
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 20)
                }
            }
            .navigationTitle("Достижения")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Готово") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
}
