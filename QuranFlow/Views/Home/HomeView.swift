import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Stats Section
                    HStack(spacing: 16) {
                        StatCard(
                            title: "Current Streak",
                            value: "\(viewModel.stats.currentStreak) Days",
                            icon: "flame.fill",
                            iconColor: .orange
                        )
                        .background(Theme.primary.opacity(0.05))

                        // Daily Progress Circle
                        VStack {
                            ZStack {
                                Circle()
                                    .stroke(Color.gray.opacity(0.1), lineWidth: 8)
                                Circle()
                                    .trim(from: 0, to: 0.8)
                                    .stroke(Theme.primary, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                                    .rotationEffect(.degrees(-90))
                                Text("80%")
                                    .font(.caption.bold())
                            }
                            .frame(width: 60, height: 60)

                            Text("Daily Goal")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Theme.primary.opacity(0.1), lineWidth: 1))
                    }
                    .padding(.horizontal)

                    // Continue CTA
                    NavigationLink(destination: MemorizationView()) {
                        HStack(spacing: 8) {
                            Image(systemName: "book.fill")
                            Text("Continue \(viewModel.continueSurah.name)")
                        }
                        .font(.headline.bold())
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Theme.primary)
                        .cornerRadius(12)
                        .shadow(color: Theme.primary.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.horizontal)

                    // Recommended Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Recommended for You")
                                .font(.headline)
                            Spacer()
                            Button("View All") {}
                                .font(.subheadline)
                                .foregroundColor(Theme.primary)
                        }
                        .padding(.horizontal)

                        VStack(spacing: 12) {
                            ForEach(viewModel.recommendedSurahs) { surah in
                                RecommendedSurahCard(surah: surah)
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Featured Banner
                    ZStack(alignment: .leading) {
                        Image(systemName: "mosque") // Placeholder for illustration
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 120)
                            .clipped()
                            .background(Theme.primary.opacity(0.8))
                            .cornerRadius(12)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Ramadan Special")
                                .font(.caption.bold())
                                .foregroundColor(.white.opacity(0.9))
                            Text("The Meaning of Fasting")
                                .font(.headline)
                                .foregroundColor(.white)
                            Button("Learn More") {}
                                .font(.caption.bold())
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.white)
                                .foregroundColor(Theme.primary)
                                .cornerRadius(20)
                                .padding(.top, 4)
                        }
                        .padding()
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
                .padding(.top)
            }
            .background(Theme.backgroundLight.ignoresSafeArea())
            .navigationTitle("QuranFlow")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Image(systemName: "line.3.horizontal")
                        .foregroundColor(Theme.primary)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "bell")
                        .foregroundColor(Theme.primary)
                }
            }
        }
    }
}

struct RecommendedSurahCard: View {
    let surah: Surah

    var body: some View {
        HStack(spacing: 16) {
            Text("\(surah.id)")
                .font(.subheadline.bold())
                .frame(width: 40, height: 40)
                .background(Theme.primary.opacity(0.05))
                .foregroundColor(Theme.primary)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 2) {
                Text(surah.name)
                    .font(.subheadline.bold())
                Text("\(surah.meaning) • \(surah.versesCount) Verses")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text(surah.arabicName)
                .font(.title3)
                .foregroundColor(Theme.primary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Theme.primary.opacity(0.1), lineWidth: 1))
    }
}

#Preview {
    HomeView()
}
