import Foundation

class MemorizationViewModel: ObservableObject {
    @Published var currentSurah: Surah = MockData.surahs[0]
    @Published var currentAyahIndex: Int = 0
    @Published var isRecording: Bool = false
    @Published var hideText: Bool = false
    @Published var recognizedWords: [RecognizedWord] = []

    var currentAyah: Ayah {
        currentSurah.ayahs.indices.contains(currentAyahIndex) ? currentSurah.ayahs[currentAyahIndex] : currentSurah.ayahs[0]
    }

    struct RecognizedWord: Identifiable {
        let id = UUID()
        let text: String
        let isCorrect: Bool
    }

    func toggleRecording() {
        isRecording.toggle()
        if isRecording {
            simulateRecognition()
        } else {
            recognizedWords = []
        }
    }

    private func simulateRecognition() {
        // Mock data to match design syntax
        recognizedWords = [
            RecognizedWord(text: "بِسْمِ", isCorrect: true),
            RecognizedWord(text: "ٱللَّهِ", isCorrect: true),
            RecognizedWord(text: "ٱلرَّحْمَـٰنِ", isCorrect: false)
        ]
    }
}
