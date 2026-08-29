import Foundation
import CoreGraphics
import UIKit

/// Physics engine for Young's double-slit interference experiment.
/// Computes 2D wave field (point-source circular waves) and 1D screen interference pattern.
final class WaveEngine: ObservableObject {

    // MARK: - Parameters (simulation units, scaled for visual clarity)

    /// Slit separation distance (sim-units, range ~10–80)
    @Published var slitSeparation: Double = 40.0

    /// Wavelength (sim-units, range ~6–30)
    @Published var wavelength: Double = 14.0

    /// Amplitude factor (0.5–1.0)
    @Published var amplitude: Double = 0.85

    /// Animation speed multiplier
    @Published var speed: Double = 1.0

    // MARK: - Derived

    /// Wave number k = 2π / λ
    var waveNumber: Double { 2.0 * .pi / wavelength }

    // MARK: - Wave field generation

    /// Compute a 2D wave-field bitmap at the given time.
    /// - Parameters:
    ///   - width: pixel width of output
    ///   - height: pixel height of output
    ///   - slitY: vertical position of the two slits (fraction 0–1)
    ///   - screenY: vertical position of the detection screen (fraction 0–1)
    ///   - time: phase time (ω·t)
    /// - Returns: UIImage for display
    func renderWaveField(
        width: Int,
        height: Int,
        slitY: Double = 0.10,
        screenY: Double = 0.88,
        time: Double
    ) -> UIImage {
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGBitmapInfo.byteOrder32Big.rawValue
            | CGImageAlphaInfo.premultipliedLast.rawValue

        guard let ctx = CGContext(
            data: nil,
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: width * 4,
            space: colorSpace,
            bitmapInfo: bitmapInfo
        ) else {
            return UIImage()
        }

        guard let buffer = ctx.data else { return UIImage() }
        let pixels = buffer.bindMemory(to: UInt32.self, capacity: width * height)

        let cx = Double(width) / 2.0
        let sy = Double(height) * slitY
        let slit1X = cx - slitSeparation / 2.0
        let slit2X = cx + slitSeparation / 2.0
        let scrY = Double(height) * screenY
        let k = waveNumber
        let halfSep = slitSeparation / 2.0

        for y in 0 ..< height {
            let py = Double(y)
            // Screen absorption: fade waves below the screen
            let screenFade: Double
            if py > scrY {
                screenFade = max(0.0, 1.0 - (py - scrY) / 10.0)
            } else {
                screenFade = 1.0
            }

            let rowOffset = y * width
            for x in 0 ..< width {
                let px = Double(x)

                let dx1 = px - slit1X
                let dy  = py - sy
                let r1  = sqrt(dx1 * dx1 + dy * dy)
                let dx2 = px - slit2X
                let r2  = sqrt(dx2 * dx2 + dy * dy)

                // Amplitude decay ~1/√r (2D circular wave), capped near source
                let amp1 = amplitude / max(sqrt(max(r1, 1.0)), 0.3)
                let amp2 = amplitude / max(sqrt(max(r2, 1.0)), 0.3)

                // Displacement: superposition of two circular waves
                let disp = (amp1 * sin(k * r1 - time) + amp2 * sin(k * r2 - time))
                    * screenFade

                // Map [-2, 2] → [0, 1]
                let raw = (disp + 2.0) / 4.0
                let v = max(0.0, min(1.0, raw))

                // Color: wave-appropriate blue-cyan palette
                let r = UInt32(v * 20)                       // subtle red tint at crests
                let g = UInt32(40 + v * 180)                 // green ramp
                let b = UInt32(120 + v * 135)                // blue base → bright cyan
                let a: UInt32 = 255

                pixels[rowOffset + x] = (a << 24) | (b << 16) | (g << 8) | r
            }
        }

        guard let cgImage = ctx.makeImage() else { return UIImage() }
        return UIImage(cgImage: cgImage)
    }

    // MARK: - Screen interference pattern

    /// Compute the 1D intensity pattern on the detection screen.
    /// Uses the exact path-difference formula (no small-angle approximation).
    /// - Parameters:
    ///   - screenWidth: points across the screen
    ///   - resolution: number of sample points
    ///   - screenDistance: distance from slits to screen (sim-units)
    /// - Returns: Array of (position: Double, intensity: Double) where intensity ∈ [0, 1]
    func screenInterferencePattern(
        screenWidth: Double,
        resolution: Int = 200,
        screenDistance: Double
    ) -> [(position: Double, intensity: Double)] {
        let halfW = screenWidth / 2.0
        let d = slitSeparation
        let lambda = wavelength

        var pattern: [(Double, Double)] = []
        pattern.reserveCapacity(resolution)

        for i in 0 ..< resolution {
            let x = -halfW + screenWidth * Double(i) / Double(resolution - 1)

            // Path lengths from each slit to screen point x
            let r1 = sqrt(screenDistance * screenDistance
                          + (x - d / 2.0) * (x - d / 2.0))
            let r2 = sqrt(screenDistance * screenDistance
                          + (x + d / 2.0) * (x + d / 2.0))

            let pathDiff = r2 - r1
            let phaseDiff = 2.0 * .pi * pathDiff / lambda

            // Intensity ∝ cos²(Δφ/2), normalised to [0, 1]
            let intensity = cos(phaseDiff / 2.0)
            let I = intensity * intensity

            pattern.append((position: x, intensity: I))
        }
        return pattern
    }

    /// Fringe spacing (small-angle approximation): Δx = λ·L / d
    var fringeSpacing: Double {
        // L ≈ screenDistance in sim-units; for a typical layout it's ~height*0.78
        // Return in sim-units so the view can scale appropriately
        wavelength * 0.78 / slitSeparation
    }
}
