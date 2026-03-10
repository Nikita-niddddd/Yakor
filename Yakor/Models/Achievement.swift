import Foundation

struct Achievement: Identifiable {
    let id: String
    let title: String
    let description: String
    let icon: String

    static let all: [Achievement] = [
        Achievement(
            id: "first_calm_morning",
            title: "Первое тихое утро",
            description: "Ты провёл первое утро без отвлечений",
            icon: "sunrise.fill"
        ),
        Achievement(
            id: "three_days_no_chaos",
            title: "3 дня без хаоса",
            description: "Три дня подряд без сильного срыва",
            icon: "flame.fill"
        ),
        Achievement(
            id: "week_in_mode",
            title: "Неделя в режиме",
            description: "Целая неделя дисциплины — отличный результат",
            icon: "star.fill"
        ),
        Achievement(
            id: "five_focus_returns",
            title: "Вернулся в фокус 5 раз",
            description: "Пять раз ты выбрал Якорь вместо срыва",
            icon: "arrow.uturn.backward.circle.fill"
        ),
        Achievement(
            id: "three_evening_routines",
            title: "3 вечера в режиме",
            description: "Три вечера подряд с соблюдением вечернего режима",
            icon: "moon.fill"
        ),
    ]
}
