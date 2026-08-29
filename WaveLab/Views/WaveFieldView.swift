import SwiftUI

/// 2D wave propagation view showing circular waves from two point sources (slits)
/// and their interference pattern.
struct WaveFieldView: View {
    @ObservedObject var engine: WaveEngine

    // Bitmap resolution (kept modest for real-time performance)
    private let gridW = 240
    private let gridH = 180

    // Rendering
    @State private var renderedImage: UIImage?

    // Slit / screen geometry (fraction of view height)
    private let slitY = 0.12
    private let screenY = 0.82

    var body: some View {
        TimelineView(.animation) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate * engine.speed * 3.0

            Canvas { context, size in
                let w = size.width
                let h = size.height

                // ---- 1. Render wave field bitmap (once per frame) ----
                let img = engine.renderWaveField(
                    width: gridW, height: gridH,
                    slitY: slitY, screenY: screenY,
                    time: t
                )
                let imgRect = CGRect(x: 0, y: 0, width: w, height: h)
                context.draw(Image(uiImage: img), in: imgRect)

                // ---- 2. Draw slit markers (aligned with bitmap grid) ----
                let cx = w / 2
                let sy = h * slitY
                let halfSep = w * CGFloat(engine.slitSeparation) / CGFloat(2 * gridW)

                // Slit 1
                drawSlit(context: context, x: cx - halfSep, y: sy, color: .white)
                // Slit 2
                drawSlit(context: context, x: cx + halfSep, y: sy, color: .white)

                // ---- 3. Draw detection screen line ----
                let scrY = h * screenY
                var screenPath = Path()
                screenPath.move(to: CGPoint(x: 10, y: scrY))
                screenPath.addLine(to: CGPoint(x: w - 10, y: scrY))
                context.stroke(screenPath, with: .color(.white.opacity(0.6)),
                               style: StrokeStyle(lineWidth: 2, dash: [6, 4]))

                // Screen label
                let labelText = Text("Detection Screen")
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.7))
                context.draw(labelText, at: CGPoint(x: w - 65, y: scrY - 12))

                // ---- 4. Draw interference fringes on the screen ----
                // Use consistent sim-units (grid width) for physics, then scale to view pixels
                let simScreenW = Double(gridW)
                let simScreenD = Double(gridH) * (screenY - slitY)
                let pattern = engine.screenInterferencePattern(
                    screenWidth: simScreenW,
                    resolution: 180,
                    screenDistance: simScreenD
                )
                let xScale = (w - 20) / CGFloat(simScreenW)
                for (pos, intensity) in pattern {
                    let sx = 10 + CGFloat(pos + simScreenW / 2.0) * xScale
                    let clampedSX = max(0, min(w, sx))
                    let bright = CGFloat(intensity)
                    // Fringe dot: brighter = more opaque white
                    let dot = Path(ellipseIn: CGRect(
                        x: clampedSX - 1.5, y: scrY - 2,
                        width: 3, height: 4
                    ))
                    let color = Color(
                        red: bright,
                        green: bright * 0.9,
                        blue: bright * 0.7
                    ).opacity(0.3 + bright * 0.7)
                    context.fill(dot, with: .color(color))
                }

                // ---- 5. Labels ----
                let s1Label = Text("S\u{2081}")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
                context.draw(s1Label, at: CGPoint(x: cx - halfSep, y: sy - 16))
                let s2Label = Text("S\u{2082}")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
                context.draw(s2Label, at: CGPoint(x: cx + halfSep, y: sy - 16))

            } // Canvas
        } // TimelineView
        .background(Color(red: 0.05, green: 0.06, blue: 0.15)) // dark navy
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.white.opacity(0.15), lineWidth: 1)
        )
    }

    // MARK: - Helpers

    private func drawSlit(context: GraphicsContext, x: CGFloat, y: CGFloat, color: Color) {
        // Small vertical gap representing a slit
        let slitH: CGFloat = 10
        var slit = Path()
        slit.move(to: CGPoint(x: x, y: y - slitH / 2))
        slit.addLine(to: CGPoint(x: x, y: y + slitH / 2))
        context.stroke(slit, with: .color(color), style: StrokeStyle(lineWidth: 3, lineCap: .round))

        // Glow
        var glow = Path(ellipseIn: CGRect(x: x - 4, y: y - slitH / 2 - 2, width: 8, height: slitH + 4))
        context.fill(glow, with: .color(color.opacity(0.3)))
    }
}
