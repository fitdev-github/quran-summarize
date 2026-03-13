import Foundation

class HomeViewModel: ObservableObject {
    @Published var stats: UserStats = MockData.userStats
    @Published var recommendedSurahs: [Surah] = Array(MockData.surahs.prefix(3))
    @Published var continueSurah: Surah = MockData.surahs[0]

    func refreshData() {
        // Logic to fetch latest stats and progress
    }
}
