import SwiftUI

struct SurahListView: View {
    @StateObject private var viewModel = SurahListViewModel()

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Tabs
                HStack(spacing: 0) {
                    TabItem(title: "Juz Amma", subtitle: "FREE", isSelected: viewModel.selectedTab == 0) {
                        viewModel.selectedTab = 0
                    }
                    TabItem(title: "All Surahs", subtitle: ".", isSelected: viewModel.selectedTab == 1) {
                        viewModel.selectedTab = 1
                    }
                }
                .background(Color.white)
                .overlay(Rectangle().frame(height: 1).foregroundColor(Theme.primary.opacity(0.1)), alignment: .bottom)

                List {
                    ForEach(viewModel.filteredSurahs) { surah in
                        NavigationLink(destination: MemorizationView()) {
                            SurahRow(surah: surah)
                        }
                        .listRowInsets(EdgeInsets())
                        .listRowSeparator(.hidden)
                    }

                    if viewModel.selectedTab == 1 {
                        Section(header: Text("PREMIUM CONTENT").font(.caption.bold()).padding(.top)) {
                            // Example Premium Locked Item
                            LockedSurahRow(name: "An-Nisa", ayahs: 176, price: "$0.99")
                        }
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("QuranFlow")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Image(systemName: "line.3.horizontal").foregroundColor(Theme.primary)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "magnifyingglass").foregroundColor(Theme.primary)
                }
            }
        }
    }
}

struct TabItem: View {
    let title: String
    let subtitle: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(title)
                    .font(.subheadline.bold())
                Text(subtitle)
                    .font(.system(size: 10))
                    .opacity(subtitle == "." ? 0 : 0.7)
            }
            .foregroundColor(isSelected ? Theme.primary : .secondary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .overlay(
                Rectangle()
                    .frame(height: 3)
                    .foregroundColor(isSelected ? Theme.primary : .clear),
                alignment: .bottom
            )
        }
    }
}

struct SurahRow: View {
    let surah: Surah

    var body: some View {
        HStack(spacing: 16) {
            Text("\(surah.id)")
                .font(.subheadline.bold())
                .frame(width: 44, height: 44)
                .background(Theme.primary.opacity(0.1))
                .foregroundColor(Theme.primary)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(surah.name)
                        .font(.body.bold())
                    if surah.progress == 1.0 {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(Theme.primary)
                            .font(.caption)
                    }
                    Spacer()
                    if surah.progress < 1.0 && surah.progress > 0 {
                         Text("Ayah 28/286") // Mock detail
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                HStack(spacing: 12) {
                    ProgressView(value: surah.progress)
                        .accentColor(Theme.primary)
                        .scaleEffect(x: 1, y: 1.5, anchor: .center)
                    Text("\(Int(surah.progress * 100))%")
                        .font(.caption.bold())
                        .foregroundColor(Theme.primary)
                }
            }
        }
        .padding()
        .background(Color.white)
        .overlay(Rectangle().frame(height: 1).foregroundColor(Theme.primary.opacity(0.05)), alignment: .bottom)
    }
}

struct LockedSurahRow: View {
    let name: String
    let ayahs: Int
    let price: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "lock.fill")
                .frame(width: 44, height: 44)
                .background(Color.gray.opacity(0.1))
                .foregroundColor(.gray)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(name)
                        .font(.body.bold())
                        .foregroundColor(.gray)
                    Spacer()
                    Text(price)
                        .font(.caption.bold())
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Theme.primary)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                Text("\(ayahs) Ayahs • Locked")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Theme.primary.opacity(0.05))
        .opacity(0.8)
    }
}

#Preview {
    SurahListView()
}
