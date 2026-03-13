import SwiftUI

struct StoreView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Featured Bundle Card
                    VStack(alignment: .leading, spacing: 12) {
                        ZStack(alignment: .bottomLeading) {
                            Rectangle()
                                .fill(Theme.primary.opacity(0.8))
                                .frame(height: 180)

                            VStack(alignment: .leading) {
                                Text("MOST POPULAR")
                                    .font(.system(size: 10, weight: .bold))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(.white.opacity(0.2))
                                    .cornerRadius(4)
                            }
                            .padding()
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Featured Bundle")
                                .font(.caption.bold())
                                .foregroundColor(Theme.primary)
                            Text("Full Quran Bundle")
                                .font(.title3.bold())

                            HStack(spacing: 8) {
                                Text("$19.99")
                                    .font(.headline)
                                    .foregroundColor(Theme.primary)
                                Text("$24.99")
                                    .font(.subheadline)
                                    .strikethrough()
                                    .foregroundColor(.secondary)
                                Text("SAVE 20%")
                                    .font(.system(size: 10, weight: .bold))
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Theme.primary)
                                    .foregroundColor(.white)
                                    .cornerRadius(4)
                            }

                            Text("Unlock all 114 Surahs for offline listening and premium tafsir study materials.")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(2)

                            PrimaryButton("Unlock Entire Library") {}
                                .padding(.top, 8)
                        }
                        .padding()
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)

                    // Categories
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            CategoryChip(title: "All Surahs", isSelected: true)
                            CategoryChip(title: "Makki", isSelected: false)
                            CategoryChip(title: "Madani", isSelected: false)
                            CategoryChip(title: "Short Surahs", isSelected: false)
                        }
                        .padding(.horizontal)
                    }

                    // Individual Surahs
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Individual Surahs").font(.headline).padding(.horizontal)

                        VStack(spacing: 0) {
                            StoreSurahRow(id: "01", name: "Al-Fatiha", type: "Free", price: "DOWNLOAD")
                            StoreSurahRow(id: "02", name: "Al-Baqarah", type: "The Cow", price: "$0.99", isPremium: true)
                            StoreSurahRow(id: "36", name: "Ya-Sin", type: "HOT", price: "$1.49", isPremium: true, isHot: true)
                        }
                    }
                }
            }
            .background(Theme.backgroundLight.ignoresSafeArea())
            .navigationTitle("Surah Store")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "magnifyingglass").foregroundColor(Theme.primary)
                }
            }
        }
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool

    var body: some View {
        Text(title)
            .font(.caption.bold())
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(isSelected ? Theme.primary : Theme.primary.opacity(0.05))
            .foregroundColor(isSelected ? .white : Theme.primary)
            .clipShape(Capsule())
    }
}

struct StoreSurahRow: View {
    let id: String
    let name: String
    let type: String
    let price: String
    var isPremium: Bool = false
    var isHot: Bool = false

    var body: some View {
        HStack(spacing: 16) {
            Text(id)
                .font(.subheadline.bold())
                .frame(width: 44, height: 44)
                .background(Theme.primary.opacity(0.05))
                .foregroundColor(Theme.primary)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(name).font(.body.bold())
                    if type == "Free" {
                        Text("Free")
                            .font(.system(size: 8, weight: .bold))
                            .padding(.horizontal, 4)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(2)
                    }
                    if isHot {
                        Text("HOT")
                            .font(.system(size: 8, weight: .bold))
                            .padding(.horizontal, 4)
                            .background(Color.orange.opacity(0.2))
                            .foregroundColor(.orange)
                            .cornerRadius(2)
                    }
                }
                Text(isPremium ? "\(type) • Premium" : type).font(.caption).foregroundColor(.secondary)
            }

            Spacer()

            Button(action: {}) {
                Text(price)
                    .font(.system(size: 10, weight: .bold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(isPremium ? Theme.primary : Theme.primary.opacity(0.1))
                    .foregroundColor(isPremium ? .white : Theme.primary)
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.white)
        .overlay(Rectangle().frame(height: 1).foregroundColor(Theme.primary.opacity(0.05)), alignment: .bottom)
    }
}

#Preview {
    StoreView()
}
