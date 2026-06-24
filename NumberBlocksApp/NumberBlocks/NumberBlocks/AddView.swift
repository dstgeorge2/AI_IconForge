import SwiftUI

/// Pick two little Numberblocks, press the button and watch them join into
/// their sum. Speaks "two plus three equals five".
struct AddView: View {
    @State private var left = 2
    @State private var right = 3
    @State private var combined = false

    private var sum: Int { min(left + right, 10) }
    private var leftBlock: Numberblock { NumberblockLibrary.block(for: left) }
    private var rightBlock: Numberblock { NumberblockLibrary.block(for: right) }
    private var sumBlock: Numberblock { NumberblockLibrary.block(for: sum) }

    var body: some View {
        ZStack {
            BackgroundView()
            VStack(spacing: 12) {
                Text(combined ? "\(left) + \(right) = \(sum)" : "Pick two friends")
                    .font(.system(size: 34, weight: .black, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.2), radius: 2, y: 2)

                Spacer()

                if combined {
                    VStack(spacing: 8) {
                        NumberblockView(block: sumBlock, maxHeight: 320)
                            .frame(maxHeight: 340)
                            .transition(.scale.combined(with: .opacity))
                        Text("makes \(sumBlock.name)!")
                            .font(.system(size: 26, weight: .heavy, design: .rounded))
                            .foregroundColor(.white)
                    }
                } else {
                    HStack(alignment: .bottom, spacing: 18) {
                        Picker(block: leftBlock, range: 1...5) { left = $0; reset() }
                        Image(systemName: "plus")
                            .font(.system(size: 40, weight: .black))
                            .foregroundColor(.white)
                            .padding(.bottom, 60)
                        Picker(block: rightBlock, range: 1...5) { right = $0; reset() }
                    }
                }

                Spacer()

                Button(action: toggle) {
                    Label(combined ? "Try Again" : "Add Them!",
                          systemImage: combined ? "arrow.counterclockwise" : "plus.circle.fill")
                        .font(.system(size: 26, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.vertical, 16)
                        .frame(maxWidth: .infinity)
                        .background(
                            Capsule().fill(LinearGradient(
                                colors: combined ? [.orange, .pink] : [.blue, .purple],
                                startPoint: .top, endPoint: .bottom))
                        )
                        .padding(.horizontal, 40)
                }
                .padding(.bottom, 24)
            }
            .padding(.top, 12)
        }
        .navigationTitle("Add Them Up!")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func toggle() {
        if combined {
            reset()
        } else {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.65)) { combined = true }
            SoundManager.shared.celebrate()
            SoundManager.shared.say("\(left) plus \(right) equals \(sum)")
        }
    }

    private func reset() {
        withAnimation(.easeInOut) { combined = false }
    }

    /// A tappable Numberblock that cycles 1→5 to choose a value.
    struct Picker: View {
        let block: Numberblock
        let range: ClosedRange<Int>
        let onChange: (Int) -> Void

        var body: some View {
            VStack(spacing: 6) {
                NumberblockView(block: block, maxHeight: 200)
                    .frame(maxHeight: 220)
                HStack(spacing: 10) {
                    stepButton("minus", to: max(range.lowerBound, block.value - 1))
                    Text("\(block.value)")
                        .font(.system(size: 28, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                        .frame(width: 40)
                    stepButton("plus", to: min(range.upperBound, block.value + 1))
                }
            }
            .onTapGesture {
                let next = block.value >= range.upperBound ? range.lowerBound : block.value + 1
                tapChange(to: next)
            }
        }

        private func stepButton(_ symbol: String, to value: Int) -> some View {
            Button {
                tapChange(to: value)
            } label: {
                Image(systemName: symbol)
                    .font(.system(size: 20, weight: .black))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(Circle().fill(block.color))
            }
        }

        private func tapChange(to value: Int) {
            SoundManager.shared.pop()
            SoundManager.shared.sayNumber(value)
            onChange(value)
        }
    }
}

#Preview {
    NavigationStack { AddView() }
}
