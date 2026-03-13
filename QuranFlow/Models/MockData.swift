import Foundation

struct MockData {
    static let surahs: [Surah] = [
        Surah(
            id: 1,
            name: "Al-Fatiha",
            arabicName: "الفاتحة",
            meaning: "The Opening",
            versesCount: 7,
            type: .makki,
            progress: 1.0,
            isPremium: false,
            ayahs: [
                Ayah(id: 1, number: 1, text: "بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ", translation: "In the name of Allah, the Entirely Merciful, the Especially Merciful"),
                Ayah(id: 2, number: 2, text: "ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَـٰلَمِينَ", translation: "All praise is due to Allah, Lord of the worlds")
            ]
        ),
        Surah(
            id: 2,
            name: "Al-Baqarah",
            arabicName: "البقرة",
            meaning: "The Cow",
            versesCount: 286,
            type: .madani,
            progress: 0.1,
            isPremium: false,
            ayahs: []
        ),
        Surah(
            id: 3,
            name: "Ali 'Imran",
            arabicName: "آل عمران",
            meaning: "Family of Imran",
            versesCount: 200,
            type: .madani,
            progress: 0.0,
            isPremium: false,
            ayahs: []
        ),
        Surah(
            id: 4,
            name: "An-Nisa",
            arabicName: "النساء",
            meaning: "The Women",
            versesCount: 176,
            type: .madani,
            progress: 0.0,
            isPremium: true,
            ayahs: []
        )
    ]

    static let userStats = UserStats(
        totalAyahsMemorized: 452,
        currentStreak: 7,
        minutesPracticed: 145,
        xpPoints: 2840,
        weeklyProgress: [
            DailyProgress(day: "Mon", minutes: 30),
            DailyProgress(day: "Tue", minutes: 80),
            DailyProgress(day: "Wed", minutes: 55),
            DailyProgress(day: "Thu", minutes: 90),
            DailyProgress(day: "Fri", minutes: 20),
            DailyProgress(day: "Sat", minutes: 40),
            DailyProgress(day: "Sun", minutes: 65)
        ]
    )
}
