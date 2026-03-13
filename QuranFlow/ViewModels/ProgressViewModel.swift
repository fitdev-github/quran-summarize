import Foundation

class ProgressViewModel: ObservableObject {
    @Published var stats: UserStats = MockData.userStats
    @Published var selectedRange: Int = 1 // 0: Day, 1: Week, 2: Month

    var timeRangeLabel: String {
        switch selectedRange {
        case 0: return "Day"
        case 1: return "Week"
        case 2: return "Month"
        default: return ""
        }
    }
}
