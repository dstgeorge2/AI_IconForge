import SwiftUI

/// A single cube with a soft 3D look.
struct CubeView: View {
    let color: Color
    var lit: Bool = true          // dimmed when not yet counted
    var size: CGFloat = 60

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.16, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [color.opacity(0.95), color.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            // top-left shine
            RoundedRectangle(cornerRadius: size * 0.16, style: .continuous)
                .fill(Color.white.opacity(0.28))
                .padding(size * 0.12)
                .blur(radius: size * 0.06)
                .mask(
                    RoundedRectangle(cornerRadius: size * 0.16, style: .continuous)
                )
            RoundedRectangle(cornerRadius: size * 0.16, style: .continuous)
                .stroke(Color.white.opacity(0.9), lineWidth: max(2, size * 0.05))
        }
        .frame(width: size, height: size)
        .opacity(lit ? 1 : 0.28)
        .scaleEffect(lit ? 1 : 0.92)
        .animation(.spring(response: 0.35, dampingFraction: 0.6), value: lit)
    }
}

/// Googly eyes + smile that sit on the top cube of a character.
struct FaceView: View {
    var size: CGFloat = 60

    var body: some View {
        VStack(spacing: size * 0.08) {
            HStack(spacing: size * 0.16) {
                eye
                eye
            }
            // smile
            Capsule()
                .fill(Color.black.opacity(0.75))
                .frame(width: size * 0.42, height: size * 0.12)
        }
    }

    private var eye: some View {
        ZStack {
            Circle().fill(Color.white)
            Circle()
                .fill(Color.black)
                .frame(width: size * 0.11, height: size * 0.11)
                .offset(y: size * 0.03)
        }
        .frame(width: size * 0.24, height: size * 0.24)
        .overlay(Circle().stroke(Color.black.opacity(0.2), lineWidth: 1))
    }
}

/// A full Numberblock character: a vertical stack of cubes with a face on top
/// and little arms. `countedTo` controls how many cubes are "lit" (for counting).
struct NumberblockView: View {
    let block: Numberblock
    var countedTo: Int? = nil       // nil = all lit
    var maxHeight: CGFloat = 360

    private var litCount: Int { countedTo ?? block.value }

    /// Cube size shrinks so tall numbers still fit on screen.
    private var cubeSize: CGFloat {
        let raw = maxHeight / CGFloat(max(block.value, 1))
        return min(78, max(26, raw))
    }

    var body: some View {
        HStack(spacing: 0) {
            arm(side: .leading)
            VStack(spacing: cubeSize * 0.06) {
                ForEach((1...block.value).reversed(), id: \.self) { index in
                    ZStack {
                        CubeView(color: block.color, lit: index <= litCount, size: cubeSize)
                        // face on the very top cube
                        if index == block.value {
                            FaceView(size: cubeSize)
                                .opacity(index <= litCount ? 1 : 0.25)
                        }
                        // small number on each cube so kids connect block ↔ digit
                        Text("\(index)")
                            .font(.system(size: cubeSize * 0.22, weight: .heavy, design: .rounded))
                            .foregroundColor(block.inkColor.opacity(0.55))
                            .offset(x: cubeSize * 0.30, y: cubeSize * 0.30)
                            .opacity(index <= litCount ? 1 : 0.2)
                    }
                }
            }
            arm(side: .trailing)
        }
    }

    private enum Side { case leading, trailing }

    private func arm(side: Side) -> some View {
        Capsule()
            .fill(block.color)
            .overlay(Capsule().stroke(Color.white.opacity(0.9), lineWidth: 2))
            .frame(width: cubeSize * 0.5, height: cubeSize * 0.16)
            .offset(y: -cubeSize * 0.3)
            .rotationEffect(.degrees(side == .leading ? 25 : -25))
            .padding(side == .leading ? .trailing : .leading, -cubeSize * 0.12)
    }
}
