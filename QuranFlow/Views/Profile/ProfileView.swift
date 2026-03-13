import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        ZStack(alignment: .bottomTrailing) {
                            Circle()
                                .fill(Theme.primary.opacity(0.1))
                                .frame(width: 100, height: 100)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 50))
                                        .foregroundColor(Theme.primary)
                                )

                            Button(action: {}) {
                                Image(systemName: "pencil")
                                    .font(.caption)
                                    .padding(6)
                                    .background(Theme.primary)
                                    .foregroundColor(.white)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                            }
                        }

                        VStack(spacing: 4) {
                            Text("Ahmed")
                                .font(.title3.bold())
                            Text("QuranFlow Gold Member")
                                .font(.caption.bold())
                                .foregroundColor(Theme.primary)
                        }
                    }
                    .padding(.top)

                    // Goals Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("My Goals").font(.headline)
                            Spacer()
                            Button("View All") {}.font(.caption.bold()).foregroundColor(Theme.primary)
                        }

                        HStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Memorize 5 ayahs daily")
                                    .font(.subheadline.bold())
                                ProgressView(value: 0.6)
                                    .accentColor(Theme.primary)
                                Text("3/5 ayahs completed today")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(Theme.primary)
                            }
                            Spacer()
                            Image(systemName: "book.pages.fill")
                                .font(.title2)
                                .frame(width: 56, height: 56)
                                .background(Theme.primary)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        .padding()
                        .background(Theme.primary.opacity(0.05))
                        .cornerRadius(16)
                    }
                    .padding(.horizontal)

                    // Settings Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("APP SETTINGS")
                            .font(.caption.bold())
                            .foregroundColor(.secondary)
                            .padding(.leading)

                        SettingsRow(icon: "brain", title: "AI Sensitivity", subtitle: "Adjust recitation detection")
                        SettingsRow(icon: "bell.badge", title: "Reminder Notifications", subtitle: "Daily prayer and hifz alerts")
                        SettingsRow(icon: "person.badge.key", title: "Account", subtitle: "Subscription and security")
                    }
                    .padding(.horizontal)
                }
            }
            .background(Theme.backgroundLight.ignoresSafeArea())
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "gearshape").foregroundColor(Theme.primary)
                }
            }
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .frame(width: 40, height: 40)
                .background(Theme.primary.opacity(0.1))
                .foregroundColor(Theme.primary)
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.bold())
                Text(subtitle)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.gray.opacity(0.4))
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
    }
}
