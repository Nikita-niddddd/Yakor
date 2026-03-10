import SwiftUI

enum DistractionType: String, CaseIterable, Codable {
    case shortVideos = "short_videos"
    case feedsAndNews = "feeds_and_news"
    case messengers = "messengers"
    case games = "games"

    var displayName: String {
        switch self {
        case .shortVideos: return "Короткие видео (TikTok, Reels, Shorts)"
        case .feedsAndNews: return "Ленты и новости"
        case .messengers: return "Мессенджеры"
        case .games: return "Игры"
        }
    }
}

enum UserGoal: String, CaseIterable, Codable {
    case stopMorningScrolling = "stop_morning_scrolling"
    case focusOnWork = "focus_on_work"
    case freeUpTime = "free_up_time"
    case lessAnxiety = "less_anxiety"
    case normalizeEvening = "normalize_evening"
    case other = "other"

    var displayName: String {
        switch self {
        case .stopMorningScrolling: return "Перестать залипать утром"
        case .focusOnWork: return "Сфокусироваться на работе / учёбе"
        case .freeUpTime: return "Освободить время на важное"
        case .lessAnxiety: return "Меньше тревоги"
        case .normalizeEvening: return "Нормализовать вечер и сон"
        case .other: return "Другое"
        }
    }

    var subtitle: String {
        switch self {
        case .stopMorningScrolling: return "Чтобы день начинался с контроля, а не с ленты."
        case .focusOnWork: return "Чтобы меньше отвлекаться и быстрее закрывать задачи."
        case .freeUpTime: return "Чтобы появились часы на спорт, хобби, саморазвитие."
        case .lessAnxiety: return "Чтобы не жить в постоянном информационном шуме."
        case .normalizeEvening: return "Чтобы не проваливаться в скроллинг перед сном."
        case .other: return "Я хочу сам указать цель."
        }
    }
}

enum ScheduleType: String, Codable {
    case fiveTwo = "five_two"
    case twoTwo = "two_two"
    case flexible = "flexible"
    case sameEveryDay = "same_every_day"

    var displayName: String {
        switch self {
        case .fiveTwo: return "5/2"
        case .twoTwo: return "2/2"
        case .flexible: return "Плавающий график"
        case .sameEveryDay: return "Каждый день одинаково"
        }
    }
}

enum SocialsForWork: String, Codable {
    case directlyRelated = "directly_related"
    case sometimesNeeded = "sometimes_needed"
    case notRelated = "not_related"

    var displayName: String {
        switch self {
        case .directlyRelated: return "Да, напрямую связана"
        case .sometimesNeeded: return "Иногда нужны по работе"
        case .notRelated: return "Нет, не связана"
        }
    }
}

enum Weekday: String, CaseIterable, Codable {
    case monday = "Mon"
    case tuesday = "Tue"
    case wednesday = "Wed"
    case thursday = "Thu"
    case friday = "Fri"
    case saturday = "Sat"
    case sunday = "Sun"

    var shortName: String {
        switch self {
        case .monday: return "Пн"
        case .tuesday: return "Вт"
        case .wednesday: return "Ср"
        case .thursday: return "Чт"
        case .friday: return "Пт"
        case .saturday: return "Сб"
        case .sunday: return "Вс"
        }
    }
}

class OnboardingState: ObservableObject {
    @Published var selectedDistractions: Set<DistractionType> = []
    @Published var selectedGoals: Set<UserGoal> = []
    @Published var customGoalText: String = ""
    @Published var socialsForWork: SocialsForWork?
    @Published var scheduleType: ScheduleType?
    @Published var workDays: Set<Weekday> = [.monday, .tuesday, .wednesday, .thursday, .friday]
    @Published var cycleStartDay: Weekday = .monday
    @Published var morningUnlockTimeWorkDays: Date = {
        var components = DateComponents()
        components.hour = 9
        components.minute = 0
        return Calendar.current.date(from: components) ?? Date()
    }()
    @Published var softWeekendEnabled: Bool = true
    @Published var morningUnlockTimeFreeDays: Date = {
        var components = DateComponents()
        components.hour = 10
        components.minute = 30
        return Calendar.current.date(from: components) ?? Date()
    }()

    func saveToUserDefaults() {
        let encoder = JSONEncoder()
        if let distractionsData = try? encoder.encode(Array(selectedDistractions)) {
            UserDefaults.standard.set(distractionsData, forKey: "selectedDistractions")
        }
        if let goalsData = try? encoder.encode(Array(selectedGoals)) {
            UserDefaults.standard.set(goalsData, forKey: "selectedGoals")
        }
        UserDefaults.standard.set(customGoalText, forKey: "customGoalText")
        if let work = socialsForWork {
            UserDefaults.standard.set(work.rawValue, forKey: "socialsForWork")
        }
        if let schedule = scheduleType {
            UserDefaults.standard.set(schedule.rawValue, forKey: "scheduleType")
        }
        if let workDaysData = try? encoder.encode(Array(workDays)) {
            UserDefaults.standard.set(workDaysData, forKey: "workDays")
        }
        UserDefaults.standard.set(cycleStartDay.rawValue, forKey: "cycleStartDay")
        UserDefaults.standard.set(morningUnlockTimeWorkDays.timeIntervalSince1970, forKey: "morningUnlockTimeWorkDays")
        UserDefaults.standard.set(softWeekendEnabled, forKey: "softWeekendEnabled")
        UserDefaults.standard.set(morningUnlockTimeFreeDays.timeIntervalSince1970, forKey: "morningUnlockTimeFreeDays")
    }

    func loadFromUserDefaults() {
        let decoder = JSONDecoder()
        if let data = UserDefaults.standard.data(forKey: "selectedDistractions"),
           let distractions = try? decoder.decode([DistractionType].self, from: data) {
            selectedDistractions = Set(distractions)
        }
        if let data = UserDefaults.standard.data(forKey: "selectedGoals"),
           let goals = try? decoder.decode([UserGoal].self, from: data) {
            selectedGoals = Set(goals)
        }
        customGoalText = UserDefaults.standard.string(forKey: "customGoalText") ?? ""
        if let workRaw = UserDefaults.standard.string(forKey: "socialsForWork") {
            socialsForWork = SocialsForWork(rawValue: workRaw)
        }
        if let scheduleRaw = UserDefaults.standard.string(forKey: "scheduleType") {
            scheduleType = ScheduleType(rawValue: scheduleRaw)
        }
        if let data = UserDefaults.standard.data(forKey: "workDays"),
           let days = try? decoder.decode([Weekday].self, from: data) {
            workDays = Set(days)
        }
        if let dayRaw = UserDefaults.standard.string(forKey: "cycleStartDay") {
            cycleStartDay = Weekday(rawValue: dayRaw) ?? .monday
        }
        let workInterval = UserDefaults.standard.double(forKey: "morningUnlockTimeWorkDays")
        if workInterval > 0 {
            morningUnlockTimeWorkDays = Date(timeIntervalSince1970: workInterval)
        }
        softWeekendEnabled = UserDefaults.standard.bool(forKey: "softWeekendEnabled")
        let freeInterval = UserDefaults.standard.double(forKey: "morningUnlockTimeFreeDays")
        if freeInterval > 0 {
            morningUnlockTimeFreeDays = Date(timeIntervalSince1970: freeInterval)
        }
    }

    var formattedWorkTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: morningUnlockTimeWorkDays)
    }

    var formattedFreeTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: morningUnlockTimeFreeDays)
    }

    var userGoalDescription: String {
        let goals = selectedGoals.map { $0.displayName }
        if selectedGoals.contains(.other) && !customGoalText.isEmpty {
            var result = goals.filter { $0 != "Другое" }
            result.append(customGoalText)
            return result.joined(separator: ", ")
        }
        return goals.joined(separator: ", ")
    }
}
