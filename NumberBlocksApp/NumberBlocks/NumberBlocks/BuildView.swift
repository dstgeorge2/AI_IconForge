import SwiftUI

/// Tap + to add a block (and become the next Numberblock), tap − to take one
/// away. Teaches that "one more" makes the next number.
struct BuildView: View {
    @State private var count = 1

    private var block: Numberblock { NumberblockLibrary.block(for: max(count, 1)) }

    var body: some View {
        ZStack {
            BackgroundView()
            VStack(spacing: 14) {
                Text(count == 0 ? "Zero" : block.name)
                    .font(.system(size: 50, weight: .black, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.2), radius: 2, y: 2)

                Text("\(count)")
                    .font(.system(size: 64, weight: .black, design: .rounded))
                    .foregroundColor(count == 0 ? .white : block.color)
                    .padding(.horizontal, 30)
                    .background(
                        Capsule().fill(Color.white.opacity(0.85))
                    )

                Spacer()

                Group {
                    if count == 0 {
                        Text("Tap + to start building!")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                    } else {
                        NumberblockView(block: block, maxHeight: 340)
                            .frame(maxHeight: 360)
                            .id(count)
                            .transition(.scale.combined(with: .opacity))
                    }
                }

                Spacer()

                HStack(spacing: 30) {
                    BuildButton(symbol: "minus", color: .red, enabled: count > 0) {
                        remove()
                    }
                    BuildButton(symbol: "plus", color: .green, enabled: count < 10) {
                        add()
                    }
                }
                .padding(.bottom, 24)
            }
            .padding(.top, 12)
        }
        .navigationTitle("Build It!")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func add() {
        guard count < 10 else {
            SoundManager.shared.say("That's the biggest, ten!")
            return
        }
        withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) { count += 1 }
        SoundManager.shared.pop()
        SoundManager.shared.say(count == 0 ? "zero" : NumberblockLibrary.block(for: count).name)
        if count == 10 { SoundManager.shared.celebrate() }
    }

    private func remove() {
        guard count > 0 else { return }
        withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) { count -= 1 }
        SoundManager.shared.tap()
        SoundManager.shared.say(count == 0 ? "zero" : NumberblockLibrary.block(for: count).name)
    }
}

struct BuildButton: View {
    let symbol: String
    let color: Color
    let enabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 50, weight: .black))
                .foregroundColor(.white)
                .frame(width: 110, height: 110)
                .background(
                    Circle().fill(LinearGradient(colors: [color, color.opacity(0.7)],
                                                 startPoint: .top, endPoint: .bottom))
                        .shadow(color: .black.opacity(0.25), radius: 5, y: 4)
                )
        }
        .opacity(enabled ? 1 : 0.4)
        .disabled(!enabled)
    }
}

#Preview {
    NavigationStack { BuildView() }
}
