import SwiftUI

struct HomeView: View {
    @EnvironmentObject var userProgress: UserProgress
    @EnvironmentObject var onboardingState: OnboardingState
    @EnvironmentObject var appState: AppState
    @State private var showForestIntro = false
    @State private var showForestDetail = false

    private let timeOfDay = TimeOfDay.current

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            ScrollView {
                VStack(spacing: 20) {
                    // 1. Greeting block
                    greetingBlock
                        .padding(.top, 20)

                    // 2. Forest scene (tappable)
                    forestBlock

                    // 3. Day status block
                    dayStatusBlock

                    // 4. Main action button
                    mainActionButton

                    // 5. Progress preview
                    progressBlock

                    // 6. User goal
                    goalBlock

                    // 7. Quick actions
                    quickActionsBlock

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 16)
            }

            if showForestIntro {
                ForestIntroOverlay(isShowing: $showForestIntro)
                    .transition(.opacity)
            }
        }
        .onAppear {
            if !appState.hasSeenForestIntro {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    withAnimation {
                        showForestIntro = true
                    }
                }
                appState.hasSeenForestIntro = true
            }
        }
        .fullScreenCover(isPresented: $showForestDetail) {
            NavigationStack {
                ForestProgressView()
                    .environmentObject(userProgress)
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button {
                                showForestDetail = false
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(.title2)
                            }
                        }
                    }
            }
        }
    }

    // MARK: - Greeting

    private var greetingBlock: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(timeOfDay.greeting)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(timeOfDay.statusMessage)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Forest Scene

    private var forestBlock: some View {
        Button {
            showForestDetail = true
        } label: {
            ForestSceneView(isCompact: true)
                .environmentObject(userProgress)
                .frame(height: 220)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Day Status

    private var dayStatusBlock: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "clock.fill")
                    .foregroundColor(.accentColor)

                Text(dayStatusText)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.85))

                Spacer()
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(.ultraThinMaterial.opacity(0.4))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                )
        )
    }

    private var dayStatusText: String {
        switch timeOfDay {
        case .morning:
            return "До \(onboardingState.formattedWorkTime) отвлекающие приложения закрыты"
        case .day:
            return "Сегодня ты в режиме фокуса"
        case .evening:
            return "Вечерний режим активен"
        case .night:
            return "Отдыхай — ограничения уже работают"
        }
    }

    // MARK: - Main Action Button

    private var mainActionButton: some View {
        let (title, icon) = mainActionInfo
        return Button {
            // Action depends on state
        } label: {
            HStack {
                Image(systemName: icon)
                Text(title)
                    .fontWeight(.semibold)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.accentColor)
            )
        }
    }

    private var mainActionInfo: (String, String) {
        switch timeOfDay {
        case .morning: return ("Я проснулся", "sun.max.fill")
        case .day: return ("Продолжить день", "arrow.forward.circle.fill")
        case .evening: return ("Указать время сна", "moon.fill")
        case .night: return ("Открыть лес", "leaf.fill")
        }
    }

    // MARK: - Progress

    private var progressBlock: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 12) {
                        statBadge(value: "\(userProgress.streakDays)", label: "дней подряд")
                        statBadge(value: "\(userProgress.forestLevel)", label: "уровень леса")
                        statBadge(value: "\(userProgress.unlockedAchievements.count)", label: "достижений")
                    }
                }
            }

            if userProgress.daysUntilNextElement > 0 {
                Text("Ещё \(userProgress.daysUntilNextElement) спокойных дней — и откроется новый объект")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            } else {
                Text("Сегодня ты уже укрепил свой лес")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(.ultraThinMaterial.opacity(0.4))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                )
        )
    }

    private func statBadge(value: String, label: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.white)
            Text(label)
                .font(.caption2)
                .foregroundColor(.white.opacity(0.6))
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Goal

    private var goalBlock: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Твоя цель: \(onboardingState.userGoalDescription)")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.85))

            Text("Я помню, ради чего ты начал")
                .font(.caption)
                .foregroundColor(.white.opacity(0.5))
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(.ultraThinMaterial.opacity(0.4))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                )
        )
    }

    // MARK: - Quick Actions

    private var quickActionsBlock: some View {
        VStack(spacing: 10) {
            quickActionRow(icon: "moon.fill", title: "Указать время сна")
            quickActionRow(icon: "calendar", title: "Изменить план на сегодня")
            quickActionRow(icon: "lock.open.fill", title: "Короткая разблокировка")
            quickActionRow(icon: "gearshape.fill", title: "Настроить рабочие приложения")
        }
    }

    private func quickActionRow(icon: String, title: String) -> some View {
        Button {
            // Quick action handler
        } label: {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.body)
                    .foregroundColor(.accentColor)
                    .frame(width: 24)

                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.85))

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.3))
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.ultraThinMaterial.opacity(0.3))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
