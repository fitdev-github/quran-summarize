import Foundation

struct Surah: Identifiable {
    let id: Int
    let name: String
    let arabicName: String
    let meaning: String
    let versesCount: Int
    let type: SurahType // Makki or Madani
    var progress: Double // 0.0 to 1.0
    let isPremium: Bool
    var ayahs: [Ayah]
}

enum SurahType: String {
    case makki = "Makki"
    case madani = "Madani"
}

struct Ayah: Identifiable {
    let id: Int
    let number: Int
    let text: String
    let translation: String
    var status: RecitationStatus = .notStarted
}

enum RecitationStatus {
    case notStarted
    case inProgress
    case correct
    case incorrect
}

struct UserStats {
    let totalAyahsMemorized: Int
    let currentStreak: Int
    let minutesPracticed: Int
    let xpPoints: Int
    let weeklyProgress: [DailyProgress]
}

struct DailyProgress: Identifiable {
    let id = UUID()
    let day: String
    let minutes: Int
}
