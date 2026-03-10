import SwiftUI

struct OnboardingScheduleSetupView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var onboardingState: OnboardingState

    private var isFormValid: Bool {
        guard onboardingState.scheduleType != nil else { return false }
        if onboardingState.scheduleType == .twoTwo {
            return true
        }
        if onboardingState.scheduleType == .flexible {
            return !onboardingState.workDays.isEmpty
        }
        return true
    }

    var body: some View {
        ZStack {
            AnimatedBackgroundView()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Давай настроим твой ритм")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Я подстрою утренние ограничения под твою неделю и твой режим.")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.top, 60)

                    // Block 1: Schedule type
                    scheduleTypeSection

                    // Block 2: Work days (conditional)
                    if let scheduleType = onboardingState.scheduleType {
                        workDaysSection(for: scheduleType)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    // Block 3: Morning unlock time
                    if onboardingState.scheduleType != nil {
                        morningUnlockSection
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    // Block 4: Weekend settings
                    if onboardingState.scheduleType != nil && onboardingState.scheduleType != .sameEveryDay {
                        weekendSection
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    Spacer(minLength: 20)

                    PrimaryButton(
                        title: "Продолжить",
                        isEnabled: isFormValid
                    ) {
                        onboardingState.saveToUserDefaults()
                        appState.navigateToNext()
                    }
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, 24)
                .animation(.easeInOut(duration: 0.4), value: onboardingState.scheduleType)
            }
        }
    }

    // MARK: - Schedule Type Section

    private var scheduleTypeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach([ScheduleType.fiveTwo, .twoTwo, .flexible, .sameEveryDay], id: \.self) { type in
                SelectableCard(
                    title: type.displayName,
                    isSelected: onboardingState.scheduleType == type
                ) {
                    onboardingState.scheduleType = type
                    if type == .fiveTwo {
                        onboardingState.workDays = [.monday, .tuesday, .wednesday, .thursday, .friday]
                    } else if type == .sameEveryDay {
                        onboardingState.workDays = Set(Weekday.allCases)
                    }
                }
            }
        }
    }

    // MARK: - Work Days Section

    @ViewBuilder
    private func workDaysSection(for type: ScheduleType) -> some View {
        switch type {
        case .fiveTwo, .flexible:
            VStack(alignment: .leading, spacing: 12) {
                Text(type == .fiveTwo ? "Рабочие дни (можно изменить):" : "Выбери рабочие дни:")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))

                HStack(spacing: 8) {
                    ForEach(Weekday.allCases, id: \.self) { day in
                        dayChip(day)
                    }
                }
            }

        case .twoTwo:
            VStack(alignment: .leading, spacing: 12) {
                Text("Первый рабочий день цикла:")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))

                HStack(spacing: 8) {
                    ForEach(Weekday.allCases, id: \.self) { day in
                        Button {
                            onboardingState.cycleStartDay = day
                        } label: {
                            Text(day.shortName)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(onboardingState.cycleStartDay == day ? .white : .white.opacity(0.7))
                                .frame(width: 40, height: 40)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(onboardingState.cycleStartDay == day ?
                                              Color.accentColor.opacity(0.6) :
                                                Color.white.opacity(0.1))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 10)
                                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                                        )
                                )
                        }
                    }
                }
            }

        case .sameEveryDay:
            EmptyView()
        }
    }

    private func dayChip(_ day: Weekday) -> some View {
        Button {
            if onboardingState.workDays.contains(day) {
                onboardingState.workDays.remove(day)
            } else {
                onboardingState.workDays.insert(day)
            }
        } label: {
            Text(day.shortName)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(onboardingState.workDays.contains(day) ? .white : .white.opacity(0.7))
                .frame(width: 40, height: 40)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(onboardingState.workDays.contains(day) ?
                              Color.accentColor.opacity(0.6) :
                                Color.white.opacity(0.1))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                )
        }
    }

    // MARK: - Morning Unlock Section

    private var morningUnlockSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Во сколько в рабочие дни можно открыть отвлекающие приложения?")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.7))

            DatePicker(
                "",
                selection: $onboardingState.morningUnlockTimeWorkDays,
                displayedComponents: .hourAndMinute
            )
            .datePickerStyle(.wheel)
            .labelsHidden()
            .frame(height: 120)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white)
            )
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .colorScheme(.light)
        }
    }

    // MARK: - Weekend Section

    private var weekendSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Toggle(isOn: $onboardingState.softWeekendEnabled) {
                Text("В выходные сделать режим мягче")
                    .font(.subheadline)
                    .foregroundColor(.white)
            }
            .tint(.accentColor)

            if onboardingState.softWeekendEnabled {
                Text("Во сколько в свободные дни можно открыть отвлекающие приложения?")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))

                DatePicker(
                    "",
                    selection: $onboardingState.morningUnlockTimeFreeDays,
                    displayedComponents: .hourAndMinute
                )
                .datePickerStyle(.wheel)
                .labelsHidden()
                .frame(height: 120)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.white)
                )
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .colorScheme(.light)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .animation(.easeInOut(duration: 0.3), value: onboardingState.softWeekendEnabled)
    }
}
