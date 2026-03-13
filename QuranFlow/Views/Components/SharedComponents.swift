import SwiftUI

struct PrimaryButton: View {
    let title: String
    let icon: String?
    let action: () -> Void

    init(_ title: String, icon: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon = icon {
                    Image(systemName: icon)
                }
                Text(title)
            }
            .font(.headline.bold())
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Theme.primary)
            .cornerRadius(12)
            .shadow(color: Theme.primary.opacity(0.3), radius: 8, x: 0, y: 4)
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let iconColor: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(iconColor)
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Text(value)
                .font(.title2.bold())
                .foregroundColor(Color.primary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Theme.primary.opacity(0.1), lineWidth: 1)
        )
    }
}

struct ArabicTextView: View {
    let text: String
    let size: CGFloat

    var body: some View {
        Text(text)
            .font(.custom("NotoSansArabic-Regular", size: size))
            .multilineTextAlignment(.center)
            .lineSpacing(10)
    }
}

struct WaveformView: View {
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<9) { i in
                RoundedRectangle(cornerRadius: 2)
                    .fill(Theme.accentGold)
                    .frame(width: 4, height: CGFloat.random(in: 10...40))
                    .opacity(Double.random(in: 0.3...1.0))
            }
        }
    }
}
