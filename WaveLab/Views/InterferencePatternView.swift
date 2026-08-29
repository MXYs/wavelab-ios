import SwiftUI

/// 1D intensity-vs-position graph showing the interference pattern on the detection screen.
/// Bright/dark fringes with labeled fringe spacing.
struct InterferencePatternView: View {
    @ObservedObject var engine: WaveEngine

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("Screen Interference Pattern")
                    .font(.caption.weight(.semibold))
                    .foregroundColor(.secondary)
                Spacer()
                Text("Δx = \(String(format: "%.1f", engine.wavelength * 0.78 / engine.slitSeparation))")
                    .font(.caption.monospaced())
                    .foregroundColor(.blue)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.blue.opacity(0.1))
                    .clipShape(Capsule())
            }

            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height

                Canvas { context, size in
                    // Background
                    context.fill(
                        Path(roundedRect: CGRect(x: 0, y: 0, width: w, height: h),
                             cornerRadius: 8),
                        with: .color(Color.black.opacity(0.25))
                    )

                    // Central axis
                    let midY = h / 2
                    var axis = Path()
                    axis.move(to: CGPoint(x: 0, y: midY))
                    axis.addLine(to: CGPoint(x: w, y: midY))
                    context.stroke(axis, with: .color(.white.opacity(0.2)),
                                   lineWidth: 1)

                    // Interference fringes — use consistent sim-units
                    let simScreenW = 240.0
                    let simScreenD = 126.0
                    let pattern = engine.screenInterferencePattern(
                        screenWidth: simScreenW,
                        resolution: 220,
                        screenDistance: simScreenD
                    )
                    let xScale = w / CGFloat(simScreenW)

                    var fringePath = Path()
                    fringePath.move(to: CGPoint(x: 0, y: midY))

                    for (pos, intensity) in pattern {
                        let px = CGFloat(pos + simScreenW / 2.0) * xScale
                        let clampedPX = max(0, min(w, px))
                        let py = midY - CGFloat(intensity) * (h * 0.40)
                        fringePath.addLine(to: CGPoint(x: clampedPX, y: py))
                    }

                    fringePath.addLine(to: CGPoint(x: w, y: midY))
                    fringePath.closeSubpath()

                    // Gradient fill for fringes
                    context.fill(fringePath, with: .linearGradient(
                        Gradient(colors: [
                            Color.blue.opacity(0.6),
                            Color.cyan.opacity(0.5),
                            Color.blue.opacity(0.6)
                        ]),
                        startPoint: CGPoint(x: 0, y: 0),
                        endPoint: CGPoint(x: 0, y: h)
                    ))

                    // Top edge (envelope)
                    var topPath = Path()
                    for (i, (pos, intensity)) in pattern.enumerated() {
                        let px = CGFloat(pos + simScreenW / 2.0) * xScale
                        let clampedPX = max(0, min(w, px))
                        let py = midY - CGFloat(intensity) * (h * 0.42)
                        if i == 0 {
                            topPath.move(to: CGPoint(x: clampedPX, y: py))
                        } else {
                            topPath.addLine(to: CGPoint(x: clampedPX, y: py))
                        }
                    }
                    context.stroke(topPath, with: .color(.white.opacity(0.9)),
                                   style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))

                } // Canvas
            } // GeometryReader
            .frame(height: 70)
        } // VStack
    }
}
