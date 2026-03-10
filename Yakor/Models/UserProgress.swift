import SwiftUI

enum ForestElement: String, CaseIterable, Codable {
    case basicForest = "basic_forest"
    case fireflies = "fireflies"
    case path = "path"
    case campfire = "campfire"
    case smallHouse = "small_house"
    case lantern = "lantern"
    case bridge = "bridge"
    case stream = "stream"

    var displayName: String {
        switch self {
        case .basicForest: return "Базовый лес"
        case .fireflies: return "Светлячки"
        case .path: return "Тропинка"
        case .campfire: return "Костёр"
        case .smallHouse: return "Домик"
        case .lantern: return "Фонарь"
        case .bridge: return "Мостик"
        case .stream: return "Ручей"
        }
    }

    var requiredDays: Int {
        switch self {
        case .basicForest: return 0
        case .fireflies: return 4
        case .path: return 5
        case .campfire: return 7
        case .smallHouse: return 10
        case .lantern: return 14
        case .bridge: return 18
        case .stream: return 21
        }
    }
}

enum TimeOfDay {
    case morning
    case day
    case evening
    case night

    static var current: TimeOfDay {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return .morning
        case 12..<17: return .day
        case 17..<21: return .evening
        default: return .night
        }
    }

    var greeting: String {
        switch self {
        case .morning: return "Доброе утро"
        case .day: return "Добрый день"
        case .evening: return "Добрый вечер"
        case .night: return "Доброй ночи"
        }
    }

    var statusMessage: String {
        switch self {
        case .morning: return "Твоё тихое утро уже началось"
        case .day: return "Сегодня ты в режиме фокуса"
        case .evening: return "Добрый вечер — держи курс"
        case .night: return "Сегодня ты держишь курс спокойно"
        }
    }
}

class UserProgress: ObservableObject {
    @Published var streakDays: Int {
        didSet { UserDefaults.standard.set(streakDays, forKey: "streakDays") }
    }
    @Published var calmMorningsCount: Int {
        didSet { UserDefaults.standard.set(calmMorningsCount, forKey: "calmMorningsCount") }
    }
    @Published var focusReturnsCount: Int {
        didSet { UserDefaults.standard.set(focusReturnsCount, forKey: "focusReturnsCount") }
    }
    @Published var completedDaysCount: Int {
        didSet { UserDefaults.standard.set(completedDaysCount, forKey: "completedDaysCount") }
    }
    @Published var eveningRoutineCount: Int {
        didSet { UserDefaults.standard.set(eveningRoutineCount, forKey: "eveningRoutineCount") }
    }
    @Published var unlockedForestElements: Set<ForestElement> {
        didSet {
            if let data = try? JSONEncoder().encode(Array(unlockedForestElements)) {
                UserDefaults.standard.set(data, forKey: "unlockedForestElements")
            }
        }
    }
    @Published var unlockedAchievements: Set<String> {
        didSet {
            if let data = try? JSONEncoder().encode(Array(unlockedAchievements)) {
                UserDefaults.standard.set(data, forKey: "unlockedAchievements")
            }
        }
    }

    init() {
        self.streakDays = UserDefaults.standard.integer(forKey: "streakDays")
        self.calmMorningsCount = UserDefaults.standard.integer(forKey: "calmMorningsCount")
        self.focusReturnsCount = UserDefaults.standard.integer(forKey: "focusReturnsCount")
        self.completedDaysCount = UserDefaults.standard.integer(forKey: "completedDaysCount")
        self.eveningRoutineCount = UserDefaults.standard.integer(forKey: "eveningRoutineCount")

        if let data = UserDefaults.standard.data(forKey: "unlockedForestElements"),
           let elements = try? JSONDecoder().decode([ForestElement].self, from: data) {
            self.unlockedForestElements = Set(elements)
        } else {
            self.unlockedForestElements = [.basicForest]
        }

        if let data = UserDefaults.standard.data(forKey: "unlockedAchievements"),
           let achievements = try? JSONDecoder().decode([String].self, from: data) {
            self.unlockedAchievements = Set(achievements)
        } else {
            self.unlockedAchievements = []
        }
    }

    func checkAndUnlockElements() {
        let totalDays = completedDaysCount
        for element in ForestElement.allCases {
            if totalDays >= element.requiredDays {
                unlockedForestElements.insert(element)
            }
        }
    }

    func checkAndUnlockAchievements() {
        if calmMorningsCount >= 1 {
            unlockedAchievements.insert("first_calm_morning")
        }
        if streakDays >= 3 {
            unlockedAchievements.insert("three_days_no_chaos")
        }
        if streakDays >= 7 {
            unlockedAchievements.insert("week_in_mode")
        }
        if focusReturnsCount >= 5 {
            unlockedAchievements.insert("five_focus_returns")
        }
        if eveningRoutineCount >= 3 {
            unlockedAchievements.insert("three_evening_routines")
        }
    }

    var forestLevel: Int {
        return unlockedForestElements.count
    }

    var nextElementToUnlock: ForestElement? {
        ForestElement.allCases
            .filter { !unlockedForestElements.contains($0) }
            .sorted { $0.requiredDays < $1.requiredDays }
            .first
    }

    var daysUntilNextElement: Int {
        guard let next = nextElementToUnlock else { return 0 }
        return max(0, next.requiredDays - completedDaysCount)
    }
}
