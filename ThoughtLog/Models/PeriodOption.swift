import Foundation

enum PeriodOption: String, CaseIterable, Identifiable {
    case today
    case threeDays
    case oneWeek
    case oneMonth

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .today: return "今日"
        case .threeDays: return "3日"
        case .oneWeek: return "1週間"
        case .oneMonth: return "1ヶ月"
        }
    }

    func startDate(from base: Date = Date()) -> Date {
        let cal = Calendar.current
        let startOfBase = cal.startOfDay(for: base)

        switch self {
        case .today:
            return startOfBase
        case .threeDays:
            return cal.date(byAdding: .day, value: -2, to: startOfBase) ?? startOfBase
        case .oneWeek:
            return cal.date(byAdding: .day, value: -6, to: startOfBase) ?? startOfBase
        case .oneMonth:
            return cal.date(byAdding: .day, value: -29, to: startOfBase) ?? startOfBase
        }
    }
}
