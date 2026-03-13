import SwiftUI

struct ProgressView: View {
    @StateObject private var viewModel = ProgressViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Range Selector
                    HStack(spacing: 40) {
                        ForEach(0..<3) { index in
                            Button(action: { viewModel.selectedRange = index }) {
                                VStack(spacing: 8) {
                                    Text(["Day", "Week", "Month"][index])
                                        .font(.subheadline.bold())
                                    Rectangle()
                                        .frame(height: 2)
                                        .foregroundColor(viewModel.selectedRange == index ? Theme.primary : .clear)
                                }
                            }
                            .foregroundColor(viewModel.selectedRange == index ? Theme.primary : .secondary)
                        }
                    }
                    .padding(.top)

                    // Main Chart Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Minutes Practiced")
                                    .font(.caption.bold())
                                    .foregroundColor(.secondary)
                                Text("\(viewModel.stats.minutesPracticed) mins")
                                    .font(.title.bold())
                            }
                            Spacer()
                            HStack(spacing: 4) {
                                Image(systemName: "arrow.up.right")
                                Text("+12%")
                            }
                            .font(.caption.bold())
                            .foregroundColor(Theme.correctGreen)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Theme.correctGreen.opacity(0.1))
                            .cornerRadius(4)
                        }

                        // Bar Chart
                        HStack(alignment: .bottom, spacing: 12) {
                            ForEach(viewModel.stats.weeklyProgress) { progress in
                                VStack(spacing: 8) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(progress.day == "Thu" ? Theme.primary : Theme.primary.opacity(0.2))
                                        .frame(height: CGFloat(progress.minutes))
                                    Text(progress.day)
                                        .font(.system(size: 10, weight: .bold))
                                        .foregroundColor(.secondary)
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }
                        .frame(height: 120)
                    }
                    .padding(24)
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.primary.opacity(0.05), lineWidth: 1))
                    .padding(.horizontal)

                    // Stats Grid
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        StatCard(title: "Total Ayahs", value: "\(viewModel.stats.totalAyahsMemorized)", icon: "book.fill", iconColor: Theme.primary)
                        StatCard(title: "Streak", value: "\(viewModel.stats.currentStreak) Days", icon: "flame.fill", iconColor: .orange)

                        // XP Points Full Width
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                HStack(spacing: 4) {
                                    Image(systemName: "star.fill")
                                    Text("XP POINTS")
                                }
                                .font(.caption.bold())
                                .foregroundColor(.secondary)
                                Spacer()
                                Text("+120 today")
                                    .font(.caption.bold())
                                    .foregroundColor(Theme.correctGreen)
                            }
                            HStack {
                                Text("\(viewModel.stats.xpPoints)")
                                    .font(.title2.bold())
                                Spacer()
                                // Mini avatars placeholder
                                HStack(spacing: -8) {
                                    ForEach(0..<3) { _ in
                                        Circle()
                                            .fill(Color.gray.opacity(0.2))
                                            .frame(width: 24, height: 24)
                                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                    }
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white)
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.primary.opacity(0.05), lineWidth: 1))
                        .gridCellColumns(2)
                    }
                    .padding(.horizontal)

                    // Recent Achievements
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Image(systemName: "trophy.fill").foregroundColor(Theme.primary)
                            Text("Recent Achievements").font(.headline)
                        }

                        AchievementRow(title: "Completed Juz Amma", desc: "Successfully memorized all surahs in Juz 30", icon: "book.closed.fill", color: Theme.primary)
                        AchievementRow(title: "Early Riser", desc: "7 days of Fajr memorization streak", icon: "clock.fill", color: .orange)
                        AchievementRow(title: "Community Pillar", desc: "Help 5 users with their recitation", icon: "person.2.fill", color: .blue, isLocked: true)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
            .background(Theme.backgroundLight.ignoresSafeArea())
            .navigationTitle("Progress & Stats")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "gearshape").foregroundColor(Theme.primary)
                }
            }
        }
    }
}

struct AchievementRow: View {
    let title: String
    let desc: String
    let icon: String
    let color: Color
    var isLocked: Bool = false

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title3)
                .frame(width: 48, height: 48)
                .background(color.opacity(0.1))
                .foregroundColor(color)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.bold())
                Text(desc)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: isLocked ? "lock.fill" : "chevron.right")
                .font(.caption)
                .foregroundColor(.gray.opacity(0.4))
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .opacity(isLocked ? 0.6 : 1.0)
    }
}

#Preview {
    ProgressView()
}
