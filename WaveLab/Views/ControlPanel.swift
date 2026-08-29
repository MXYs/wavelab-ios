import SwiftUI

/// Parameter control panel with sliders for slit separation, wavelength, amplitude, and speed.
struct ControlPanel: View {
    @ObservedObject var engine: WaveEngine

    var body: some View {
        VStack(spacing: 0) {
            // Drag handle
            Capsule()
                .fill(Color.secondary.opacity(0.4))
                .frame(width: 36, height: 5)
                .padding(.top, 8)
                .padding(.bottom, 12)

            // ---- Slit Separation ----
            ParamRow(
                icon: "arrow.left.and.right",
                label: "Slit Separation  d",
                value: String(format: "%.0f", engine.slitSeparation),
                range: 10 ... 80,
                binding: $engine.slitSeparation,
                color: .orange
            )

            Divider().background(Color.secondary.opacity(0.2)).padding(.vertical, 6)

            // ---- Wavelength ----
            ParamRow(
                icon: "waveform",
                label: "Wavelength  λ",
                value: String(format: "%.0f", engine.wavelength),
                range: 6 ... 30,
                binding: $engine.wavelength,
                color: .blue
            )

            Divider().background(Color.secondary.opacity(0.2)).padding(.vertical, 6)

            // ---- Amplitude ----
            ParamRow(
                icon: "speaker.wave.2",
                label: "Amplitude  A",
                value: String(format: "%.2f", engine.amplitude),
                range: 0.3 ... 1.0,
                binding: $engine.amplitude,
                color: .purple
            )

            Divider().background(Color.secondary.opacity(0.2)).padding(.vertical, 6)

            // ---- Speed ----
            ParamRow(
                icon: "forward",
                label: "Animation Speed",
                value: String(format: "%.1f×", engine.speed),
                range: 0.2 ... 3.0,
                binding: $engine.speed,
                color: .green
            )
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 24)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.15), radius: 8, y: -2)
    }
}

// MARK: - Single parameter row

private struct ParamRow: View {
    let icon: String
    let label: String
    let value: String
    let range: ClosedRange<Double>
    @Binding var binding: Double
    let color: Color

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 13))
                .foregroundColor(color)
                .frame(width: 22)

            Text(label)
                .font(.caption.weight(.medium))
                .foregroundColor(.primary)
                .frame(width: 110, alignment: .leading)

            Slider(value: $binding, in: range)
                .tint(color)

            Text(value)
                .font(.caption.monospaced())
                .foregroundColor(.secondary)
                .frame(width: 44, alignment: .trailing)
        }
        .padding(.vertical, 4)
    }
}
