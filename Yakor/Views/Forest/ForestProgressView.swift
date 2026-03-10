import SwiftUI

struct ForestProgressView: View {
    @EnvironmentObject var userProgress: UserProgress
    @State private var showAchievements = false

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            ScrollView {
                VStack(spacing: 24) {
                    // Large forest scene
                    ForestSceneView(isCompact: false)
                        .environmentObject(userProgress)
                        .frame(height: 350)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .padding(.horizontal, 16)
                        .padding(.top, 20)

                    // Progress info
                    VStack(spacing: 16) {
                        Text("Твой лес")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        // Unlocked elements
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Открытые элементы")
                                .font(.headline)
                                .foregroundColor(.white)

                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 12) {
                                ForEach(ForestElement.allCases, id: \.self) { element in
                                    let isUnlocked = userProgress.unlockedForestElements.contains(element)
                                    VStack(spacing: 4) {
                                        Image(systemName: isUnlocked ? "checkmark.circle.fill" : "lock.fill")
                                            .font(.title2)
                                            .foregroundColor(isUnlocked ? .green : .gray)

                                        Text(element.displayName)
                                            .font(.caption)
                                            .foregroundColor(isUnlocked ? .white : .white.opacity(0.4))
                                            .multilineTextAlignment(.center)

                                        if !isUnlocked {
                                            Text("День \(element.requiredDays)")
                                                .font(.caption2)
                                                .foregroundColor(.white.opacity(0.3))
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(12)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(.ultraThinMaterial.opacity(0.4))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(
                                                        isUnlocked ? Color.green.opacity(0.3) : Color.white.opacity(0.1),
                                                        lineWidth: 1
                                                    )
                                            )
                                    )
                                }
                            }
                        }
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.ultraThinMaterial.opacity(0.3))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                                )
                        )

                        // Next element progress
                        if let next = userProgress.nextElementToUnlock {
                            VStack(spacing: 8) {
                                Text("Следующий элемент: \(next.displayName)")
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.8))

                                let progress = min(1.0, Double(userProgress.completedDaysCount) / Double(next.requiredDays))
                                ProgressView(value: progress)
                                    .tint(.accentColor)

                                Text("Осталось \(userProgress.daysUntilNextElement) дней")
                                    .font(.caption)
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(.ultraThinMaterial.opacity(0.3))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                                    )
                            )
                        }

                        // Achievements button
                        Button {
                            showAchievements = true
                        } label: {
                            HStack {
                                Image(systemName: "trophy.fill")
                                    .foregroundColor(.yellow)
                                Text("Открыть достижения")
                                    .fontWeight(.medium)
                                Spacer()
                                Text("\(userProgress.unlockedAchievements.count)/\(Achievement.all.count)")
                                    .foregroundColor(.white.opacity(0.6))
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.white.opacity(0.4))
                            }
                            .foregroundColor(.white)
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(.ultraThinMaterial.opacity(0.3))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                                    )
                            )
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 40)
                }
            }
        }
        .sheet(isPresented: $showAchievements) {
            AchievementsView()
                .environmentObject(userProgress)
        }
    }
}
