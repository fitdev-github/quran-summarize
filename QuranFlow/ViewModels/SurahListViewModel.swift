import Foundation

class SurahListViewModel: ObservableObject {
    @Published var surahs: [Surah] = MockData.surahs
    @Published var selectedTab: Int = 0 // 0: Juz Amma, 1: All Surahs

    var filteredSurahs: [Surah] {
        if selectedTab == 0 {
            // Mocking Juz Amma for simplicity
            return surahs.filter { $0.id >= 78 || $0.id <= 1 }
        }
        return surahs
    }
}
