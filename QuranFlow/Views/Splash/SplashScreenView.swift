import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false
    @State private var opacity = 0.5

    var body: some View {
        if isActive {
            MainTabView()
        } else {
            ZStack {
                Theme.primary
                    .ignoresSafeArea()

                // Decorative Background Pattern (Simulated)
                Image(systemName: "hexagon.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 400)
                    .foregroundColor(.white.opacity(0.05))
                    .rotationEffect(.degrees(45))

                VStack(spacing: 30) {
                    // Logo Icon
                    ZStack {
                        Circle()
                            .fill(Theme.accentGold.opacity(0.2))
                            .frame(width: 160, height: 160)
                            .blur(radius: 20)

                        Circle()
                            .fill(Theme.primary)
                            .frame(width: 120, height: 120)
                            .overlay(
                                Circle()
                                    .stroke(Theme.accentGold.opacity(0.5), lineWidth: 2)
                            )

                        Image(systemName: "book.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color(hex: "F3E5AB"), Theme.accentGold],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                    }

                    VStack(spacing: 12) {
                        Text("QuranFlow")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color(hex: "F3E5AB"), Theme.accentGold],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )

                        Text("\"Elevate your daily connection with the Divine.\"")
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }

                    Spacer()

                    VStack(spacing: 20) {
                        PrimaryButton("Get Started") {
                            withAnimation {
                                isActive = true
                            }
                        }
                        .background(Theme.accentGold)
                        .cornerRadius(12)
                        .foregroundColor(Theme.primary)

                        HStack(spacing: 8) {
                            Circle().fill(Theme.accentGold).frame(width: 8, height: 8)
                            Circle().fill(Theme.accentGold.opacity(0.3)).frame(width: 8, height: 8)
                            Circle().fill(Theme.accentGold.opacity(0.3)).frame(width: 8, height: 8)
                        }

                        Button(action: {}) {
                            Text("Already have an account? ")
                                .foregroundColor(.white.opacity(0.6)) +
                            Text("Sign In")
                                .foregroundColor(Theme.accentGold)
                                .fontWeight(.bold)
                        }
                        .font(.footnote)
                    }
                    .padding(.bottom, 40)
                }
                .padding()
                .opacity(opacity)
                .onAppear {
                    withAnimation(.easeIn(duration: 1.2)) {
                        self.opacity = 1.0
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
