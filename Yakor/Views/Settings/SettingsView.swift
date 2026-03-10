import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var onboardingState: OnboardingState
    @EnvironmentObject var userProgress: UserProgress
    @State private var showResetAlert = false

    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedBackgroundView()

                ScrollView {
                    VStack(spacing: 16) {
                        // Schedule section
                        settingsSection(title: "Расписание") {
                            if let schedule = onboardingState.scheduleType {
                                settingsRow(icon: "calendar", title: "Тип графика", value: schedule.displayName)
                            }
                            settingsRow(icon: "sunrise.fill", title: "Разблок (рабочие)", value: onboardingState.formattedWorkTime)
                            if onboardingState.softWeekendEnabled {
                                settingsRow(icon: "sun.max.fill", title: "Разблок (выходные)", value: onboardingState.formattedFreeTime)
                            }
                        }

                        // Distractions section
                        settingsSection(title: "Ограничения") {
                            ForEach(Array(onboardingState.selectedDistractions), id: \.self) { distraction in
                                settingsRow(icon: "nosign", title: distraction.displayName, value: "")
                            }
                        }

                        // Work relation
                        if let work = onboardingState.socialsForWork {
                            settingsSection(title: "Работа и соцсети") {
                                settingsRow(icon: "briefcase.fill", title: "Связь с работой", value: work.displayName)
                            }
                        }

                        // Stats
                        settingsSection(title: "Статистика") {
                            settingsRow(icon: "flame.fill", title: "Дней подряд", value: "\(userProgress.streakDays)")
                            settingsRow(icon: "sun.max.fill", title: "Спокойных утр", value: "\(userProgress.calmMorningsCount)")
                            settingsRow(icon: "checkmark.circle.fill", title: "Завершённых дней", value: "\(userProgress.completedDaysCount)")
                            settingsRow(icon: "trophy.fill", title: "Достижений", value: "\(userProgress.unlockedAchievements.count)/\(Achievement.all.count)")
                        }

                        // About
                        settingsSection(title: "О приложении") {
                            settingsRow(icon: "anchor", title: "Якорь", value: "Версия 1.0")
                        }

                        // Reset (danger zone)
                        Button {
                            showResetAlert = true
                        } label: {
                            HStack {
                                Image(systemName: "arrow.counterclockwise")
                                Text("Сбросить все настройки")
                            }
                            .font(.subheadline)
                            .foregroundColor(.red.opacity(0.8))
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(.ultraThinMaterial.opacity(0.3))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(Color.red.opacity(0.2), lineWidth: 1)
                                    )
                            )
                        }

                        Spacer(minLength: 40)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 20)
                }
            }
            .navigationTitle("Настройки")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .alert("Сбросить настройки?", isPresented: $showResetAlert) {
                Button("Отмена", role: .cancel) {}
                Button("Сбросить", role: .destructive) {
                    resetAll()
                }
            } message: {
                Text("Все данные онбординга и прогресса будут удалены. Это действие нельзя отменить.")
            }
        }
    }

    private func settingsSection(title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .padding(.leading, 4)

            VStack(spacing: 1) {
                content()
            }
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(.ultraThinMaterial.opacity(0.4))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }

    private func settingsRow(icon: String, title: String, value: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.body)
                .foregroundColor(.accentColor)
                .frame(width: 24)

            Text(title)
                .font(.subheadline)
                .foregroundColor(.white)

            Spacer()

            Text(value)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.6))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private func resetAll() {
        let keys = [
            "hasCompletedOnboarding", "hasSeenWelcome", "hasSeenForestIntro",
            "selectedDistractions", "selectedGoals", "customGoalText",
            "socialsForWork", "scheduleType", "workDays", "cycleStartDay",
            "morningUnlockTimeWorkDays", "softWeekendEnabled", "morningUnlockTimeFreeDays",
            "streakDays", "calmMorningsCount", "focusReturnsCount",
            "completedDaysCount", "eveningRoutineCount",
            "unlockedForestElements", "unlockedAchievements"
        ]
        for key in keys {
            UserDefaults.standard.removeObject(forKey: key)
        }
    }
}
