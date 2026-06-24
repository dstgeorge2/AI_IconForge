import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView()
                VStack(spacing: 28) {
                    Spacer().frame(height: 8)

                    Text("Numberblocks")
                        .font(.system(size: 46, weight: .black, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(colors: [.red, .orange, .yellow, .green, .blue, .purple],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .shadow(color: .black.opacity(0.15), radius: 2, y: 2)

                    Text("Tap, count and play!")
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.95))

                    // a little row of friends waving hello
                    HStack(alignment: .bottom, spacing: 6) {
                        ForEach(1...5, id: \.self) { n in
                            NumberblockView(block: NumberblockLibrary.block(for: n), maxHeight: 120)
                                .frame(height: 120)
                        }
                    }
                    .padding(.vertical, 4)

                    VStack(spacing: 18) {
                        MenuButton(title: "Meet the Numberblocks",
                                   subtitle: "Count each friend",
                                   icon: "hand.wave.fill",
                                   colors: [.red, .orange]) {
                            MeetView()
                        }
                        MenuButton(title: "Build It!",
                                   subtitle: "Add blocks to grow",
                                   icon: "square.stack.3d.up.fill",
                                   colors: [.green, .teal]) {
                            BuildView()
                        }
                        MenuButton(title: "Add Them Up!",
                                   subtitle: "Put two together",
                                   icon: "plus.circle.fill",
                                   colors: [.blue, .purple]) {
                            AddView()
                        }
                    }
                    .padding(.horizontal, 28)

                    Spacer()
                }
                .padding(.top, 12)
            }
        }
    }
}

/// A big, friendly navigation button.
struct MenuButton<Destination: View>: View {
    let title: String
    let subtitle: String
    let icon: String
    let colors: [Color]
    @ViewBuilder let destination: () -> Destination

    var body: some View {
        NavigationLink {
            destination()
        } label: {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 56)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 24, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                    Text(subtitle)
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.9))
                }
                Spacer()
                Image(systemName: "chevron.right.circle.fill")
                    .font(.system(size: 26))
                    .foregroundColor(.white.opacity(0.85))
            }
            .padding(18)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing))
                    .shadow(color: .black.opacity(0.2), radius: 6, y: 4)
            )
        }
        .simultaneousGesture(TapGesture().onEnded {
            SoundManager.shared.tap()
        })
    }
}

/// Soft sky-and-grass playground backdrop.
struct BackgroundView: View {
    var body: some View {
        LinearGradient(
            colors: [Color(red: 0.53, green: 0.81, blue: 0.98),
                     Color(red: 0.78, green: 0.92, blue: 1.0)],
            startPoint: .top, endPoint: .bottom
        )
        .overlay(alignment: .bottom) {
            Ellipse()
                .fill(Color(red: 0.55, green: 0.83, blue: 0.45))
                .frame(height: 220)
                .scaleEffect(x: 1.6)
                .offset(y: 120)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
