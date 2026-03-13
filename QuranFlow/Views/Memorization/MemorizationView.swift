import SwiftUI

struct MemorizationView: View {
    @StateObject private var viewModel = MemorizationViewModel()
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "arrow.left")
                        .foregroundColor(Theme.primary)
                        .padding(10)
                        .background(Theme.primary.opacity(0.1))
                        .clipShape(Circle())
                }

                Spacer()

                VStack {
                    Text("QuranFlow")
                        .font(.headline.bold())
                        .foregroundColor(Theme.primary)
                    Text("Surah \(viewModel.currentSurah.name), Ayah \(viewModel.currentAyah.number)")
                        .font(.caption)
                        .foregroundColor(Theme.primary.opacity(0.6))
                }

                Spacer()

                Button(action: {}) {
                    Image(systemName: "gearshape")
                        .foregroundColor(Theme.primary)
                        .padding(10)
                }
            }
            .padding()
            .background(Color.white.opacity(0.5))

            Spacer()

            // Main Content
            VStack(spacing: 40) {
                // Hide Text Toggle
                HStack {
                    Spacer()
                    Toggle("Hide Text", isOn: $viewModel.hideText)
                        .labelsHidden()
                        .toggleStyle(SwitchToggleStyle(tint: Theme.primary))
                    Text("Hide Text")
                        .font(.caption.bold())
                        .foregroundColor(Theme.primary.opacity(0.7))
                }
                .padding(.horizontal, 30)

                // Arabic Display
                VStack(spacing: 24) {
                    if viewModel.hideText {
                        Text("Recite aloud to reveal text")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .italic()
                    } else {
                        // Word by word display
                        HStack(spacing: 12) {
                            if viewModel.recognizedWords.isEmpty {
                                Text(viewModel.currentAyah.text)
                                    .font(.custom("NotoSansArabic-Bold", size: 48))
                                    .multilineTextAlignment(.center)
                                    .foregroundColor(Theme.primary.opacity(0.3))
                            } else {
                                ForEach(viewModel.recognizedWords) { word in
                                    Text(word.text)
                                        .font(.custom("NotoSansArabic-Bold", size: 48))
                                        .foregroundColor(word.isCorrect ? Theme.correctGreen : Theme.errorRed)
                                        .underline(!word.isCorrect, color: Theme.errorRed.opacity(0.3))
                                }
                            }
                        }
                        .environment(\.layoutDirection, .rightToLeft)
                    }

                    Text("\"\(viewModel.currentAyah.translation)\"")
                        .font(.caption)
                        .foregroundColor(Theme.primary.opacity(0.4))
                        .italic()
                        .padding(.horizontal, 40)
                        .multilineTextAlignment(.center)
                }

                // Feedback message
                if let lastWord = viewModel.recognizedWords.last, !lastWord.isCorrect {
                    HStack {
                        Image(systemName: "exclamationmark.circle.fill")
                            .foregroundColor(Theme.errorRed)
                        Text("Check your pronunciation of '\(lastWord.text)'")
                            .font(.caption.bold())
                            .foregroundColor(Theme.errorRed)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Theme.errorRed.opacity(0.1))
                    .cornerRadius(12)
                }
            }

            Spacer()

            // Bottom Interaction Section
            VStack(spacing: 24) {
                WaveformView()
                    .frame(height: 60)
                    .opacity(viewModel.isRecording ? 1 : 0.2)

                Button(action: { viewModel.toggleRecording() }) {
                    ZStack {
                        Circle()
                            .fill(Theme.primary.opacity(viewModel.isRecording ? 0.2 : 0))
                            .frame(width: 120, height: 120)
                            .scaleEffect(viewModel.isRecording ? 1.2 : 1)
                            .animation(.easeInOut(duration: 1).repeatForever(), value: viewModel.isRecording)

                        Circle()
                            .fill(Theme.primary)
                            .frame(width: 80, height: 80)
                            .shadow(color: Theme.primary.opacity(0.3), radius: 10, y: 5)

                        Image(systemName: viewModel.isRecording ? "stop.fill" : "mic.fill")
                            .font(.title)
                            .foregroundColor(.white)
                    }
                }

                Text(viewModel.isRecording ? "Tap to Stop" : "Tap to Recite")
                    .font(.caption.bold())
                    .tracking(2)
                    .foregroundColor(Theme.primary)
                    .padding(.bottom, 30)
            }
            .frame(maxWidth: .infinity)
            .background(Color.white)
            .cornerRadius(40, corners: [.topLeft, .topRight])
            .shadow(color: Color.black.opacity(0.05), radius: 20, y: -10)
        }
        .background(Theme.backgroundLight.ignoresSafeArea())
    }
}

// Helper for specific corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

#Preview {
    MemorizationView()
}
