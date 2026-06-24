import SwiftUI

/// Swipe through the friends. Tap the big "Count!" button to light up each
/// block one at a time while the number is spoken out loud.
struct MeetView: View {
    @State private var selection = 1
    @State private var counted = 0
    @State private var isCounting = false

    private var block: Numberblock { NumberblockLibrary.block(for: selection) }

    var body: some View {
        ZStack {
            BackgroundView()
            VStack(spacing: 16) {
                Text(block.name)
                    .font(.system(size: 52, weight: .black, design: .rounded))
                    .foregroundColor(block.inkColor == .white ? .white : block.color)
                    .shadow(color: .black.opacity(0.15), radius: 2, y: 2)
                    .id(block.name)

                TabView(selection: $selection) {
                    ForEach(NumberblockLibrary.all) { nb in
                        VStack {
                            Spacer()
                            NumberblockView(block: nb,
                                            countedTo: nb.value == selection ? counted : nil,
                                            maxHeight: 360)
                                .frame(maxHeight: 380)
                                .onTapGesture { startCounting() }
                            Spacer()
                        }
                        .tag(nb.value)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .onChange(of: selection) { _ in
                    resetCount()
                    SoundManager.shared.say(block.name)
                }

                Text(block.fact)
                    .font(.system(size: 19, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .frame(height: 56)

                Button(action: startCounting) {
                    Label(isCounting ? "Counting…" : "Count!",
                          systemImage: "sparkles")
                        .font(.system(size: 26, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.vertical, 16)
                        .frame(maxWidth: .infinity)
                        .background(
                            Capsule().fill(LinearGradient(colors: [block.color, block.color.opacity(0.7)],
                                                          startPoint: .top, endPoint: .bottom))
                        )
                        .padding(.horizontal, 40)
                }
                .disabled(isCounting)

                Spacer().frame(height: 10)
            }
            .padding(.top, 8)
        }
        .navigationTitle("Meet")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { SoundManager.shared.say(block.name) }
    }

    private func resetCount() {
        counted = 0
        isCounting = false
    }

    private func startCounting() {
        guard !isCounting else { return }
        counted = 0
        isCounting = true
        countNext()
    }

    private func countNext() {
        let next = counted + 1
        guard next <= block.value else {
            isCounting = false
            SoundManager.shared.celebrate()
            // say the whole name once finished
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                SoundManager.shared.say(block.name)
            }
            return
        }
        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
            counted = next
        }
        SoundManager.shared.pop()
        SoundManager.shared.sayNumber(next)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
            countNext()
        }
    }
}

#Preview {
    NavigationStack { MeetView() }
}
