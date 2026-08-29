import SwiftUI

/// Root view: wave field (top) + controls (bottom), with interference pattern in between.
struct ContentView: View {
    @StateObject private var engine = WaveEngine()

    var body: some View {
        ZStack {
            // Background
            Color(red: 0.08, green: 0.09, blue: 0.18)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // ---- Header ----
                headerView
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                // ---- Wave Field (main visualisation) ----
                WaveFieldView(engine: engine)
                    .padding(.horizontal, 12)
                    .padding(.top, 8)

                // ---- Interference pattern graph ----
                InterferencePatternView(engine: engine)
                    .padding(.horizontal, 20)
                    .padding(.top, 10)

                // ---- Control Panel (bottom) ----
                ControlPanel(engine: engine)
                    .padding(.top, 8)
            }
        }
    }

    // MARK: - Header

    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Young's Double-Slit")
                    .font(.title3.weight(.bold))
                    .foregroundColor(.white)
                Text("Wave Interference Lab")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.55))
            }
            Spacer()
            HStack(spacing: 6) {
                Image(systemName: "circle.fill")
                    .font(.system(size: 6))
                    .foregroundColor(.blue)
                Text("S\u{2081}")
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.5))
                Image(systemName: "circle.fill")
                    .font(.system(size: 6))
                    .foregroundColor(.orange)
                Text("S\u{2082}")
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.5))
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(Color.white.opacity(0.08))
            .clipShape(Capsule())
        }
    }
}
