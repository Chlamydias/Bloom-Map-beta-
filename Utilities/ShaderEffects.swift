//
//  ShaderEffects.swift
//  Bloom Map
//
//  Metal shader effect modifiers for CRT aesthetics
//

import SwiftUI

// MARK: - Chromatic Aberration Effect
/// Applies chromatic aberration effect that splits RGB channels based on device motion
struct ChromaticAberrationEffect: ViewModifier {
    let strength: Float
    let pitch: Double
    let roll: Double
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            // Convert pitch and roll to offset direction
            let offsetX = Float(roll * Constants.CRTEffects.chromaticAberrationGyroMultiplier)
            let offsetY = Float(pitch * Constants.CRTEffects.chromaticAberrationGyroMultiplier)
            
            // Calculate appropriate maxSampleOffset for the effect
            let maxOffset = CGFloat(strength) * 3.0 + 10
            
            content
                .layerEffect(
                    ShaderLibrary.chromaticAberration(
                        .float(strength),
                        .float2(offsetX, offsetY)
                    ),
                    maxSampleOffset: CGSize(width: maxOffset, height: maxOffset)
                )
        } else {
            content
        }
    }
}

extension View {
    /// Applies chromatic aberration effect
    /// - Parameters:
    ///   - strength: Intensity of the aberration (default: 0.5)
    ///   - pitch: Device pitch for gyro-based offset
    ///   - roll: Device roll for gyro-based offset
    func chromaticAberration(strength: Float = 0.5, pitch: Double = 0, roll: Double = 0) -> some View {
        modifier(ChromaticAberrationEffect(strength: strength, pitch: pitch, roll: roll))
    }
}

// MARK: - Phosphor Glow Effect
/// Applies a phosphor-like glow effect simulating CRT screen bloom
struct PhosphorGlowEffect: ViewModifier {
    let intensity: Float
    let brightness: Float
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            let maxOffset = CGFloat(intensity) * 2.5 + 10
            content
                .layerEffect(
                    ShaderLibrary.phosphorGlow(
                        .float(intensity),
                        .float(brightness)
                    ),
                    maxSampleOffset: CGSize(width: maxOffset, height: maxOffset)
                )
        } else {
            content
        }
    }
}

extension View {
    /// Applies phosphor glow effect
    /// - Parameters:
    ///   - intensity: Glow intensity (default: 1)
    ///   - brightness: Brightness multiplier (default: 1)
    func phosphorGlow(intensity: Float = 1, brightness: Float = 1) -> some View {
        modifier(PhosphorGlowEffect(intensity: intensity, brightness: brightness))
    }
}

// MARK: - CRT Scanline Effect
/// Applies horizontal scanlines with subtle animation
struct CRTScanlinesEffect: ViewModifier {
    let lineHeight: Float
    let intensity: Float
    @State private var startTime = Date()
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            let time = startTime
            content
                .visualEffect { content, proxy in
                    content
                        .layerEffect(
                            ShaderLibrary.crtScanlines(
                                .float(lineHeight),
                                .float(intensity),
                                .float(Float(Date().timeIntervalSince(time)))
                            ),
                            maxSampleOffset: .zero
                        )
                }
        } else {
            content
        }
    }
}

extension View {
    /// Applies CRT scanlines effect
    /// - Parameters:
    ///   - lineHeight: Height between scanlines (default: 3.0)
    ///   - intensity: Darkness of scanlines (default: 0.3)
    func crtScanlines(lineHeight: Float = 3.0, intensity: Float = 0.3) -> some View {
        modifier(CRTScanlinesEffect(lineHeight: lineHeight, intensity: intensity))
    }
}

// MARK: - CRT Combined Effect
/// Combined effect with scanlines, vignette, and noise
struct CRTCombinedEffect: ViewModifier {
    let lineHeight: Float
    let scanlineIntensity: Float
    let curvature: Float
    @State private var startTime = Date()
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            let time = startTime
            content
                .visualEffect { content, proxy in
                    content
                        .layerEffect(
                            ShaderLibrary.crtCombined(
                                .float(lineHeight),
                                .float(scanlineIntensity),
                                .float(Float(Date().timeIntervalSince(time))),
                                .float(curvature)
                            ),
                            maxSampleOffset: .zero
                        )
                }
        } else {
            content
        }
    }
}

extension View {
    /// Applies combined CRT effect
    /// - Parameters:
    ///   - lineHeight: Height between scanlines (default: 3.0)
    ///   - scanlineIntensity: Darkness of scanlines (default: 0.25)
    ///   - curvature: Screen curvature intensity (default: 1.0)
    func crtCombined(
        lineHeight: Float = 3.0,
        scanlineIntensity: Float = 0.25,
        curvature: Float = 1.0
    ) -> some View {
        modifier(CRTCombinedEffect(
            lineHeight: lineHeight,
            scanlineIntensity: scanlineIntensity,
            curvature: curvature
        ))
    }
}

// MARK: - Horizontal Chromatic Aberration Effect
/// Applies chromatic aberration only on the horizontal axis (for scan line effect)
struct HorizontalChromaticAberrationEffect: ViewModifier {
    let strength: Float
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            let maxOffset = CGFloat(strength) * 2.0 + 10
            content
                .layerEffect(
                    ShaderLibrary.horizontalChromaticAberration(
                        .float(strength)
                    ),
                    maxSampleOffset: CGSize(width: maxOffset, height: 10)
                )
        } else {
            content
        }
    }
}

extension View {
    /// Applies horizontal chromatic aberration
    /// - Parameter strength: Intensity of the aberration (default: 5.0)
    func horizontalChromaticAberration(strength: Float = 5.0) -> some View {
        modifier(HorizontalChromaticAberrationEffect(strength: strength))
    }
}

// MARK: - Extreme Contrast Effect
/// Applies extreme contrast boost for intense CRT scan line effect
struct ExtremeContrastEffect: ViewModifier {
    let intensity: Float
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            content
                .layerEffect(
                    ShaderLibrary.extremeContrast(
                        .float(intensity)
                    ),
                    maxSampleOffset: .zero
                )
        } else {
            content
        }
    }
}

extension View {
    /// Applies extreme contrast effect
    /// - Parameter intensity: Contrast intensity (default: 2.0)
    func extremeContrast(intensity: Float = 2.0) -> some View {
        modifier(ExtremeContrastEffect(intensity: intensity))
    }
}

<<<<<<< Updated upstream
// MARK: - Static Noise Effect
/// GPU-accelerated static noise for CRT scan line trail effect
/// Replaces CPU-intensive Canvas drawing with shader-based noise generation
struct StaticNoiseEffect: ViewModifier {
    let time: Float
    let intensity: Float
    let density: Float
    let trailHeight: Float

    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            content
                .colorEffect(
                    ShaderLibrary.staticNoise(
                        .float(time),
                        .float(intensity),
                        .float(density),
                        .float(trailHeight)
                    )
=======
// MARK: - Color Inversion Effect
/// Inverts colors for scan line effect
struct ColorInversionEffect: ViewModifier {
    let intensity: Float
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            content
                .layerEffect(
                    ShaderLibrary.colorInversion(
                        .float(intensity)
                    ),
                    maxSampleOffset: .zero
>>>>>>> Stashed changes
                )
        } else {
            content
        }
    }
}

extension View {
<<<<<<< Updated upstream
    /// Applies GPU-accelerated static noise effect
    /// - Parameters:
    ///   - time: Animation time for noise variation
    ///   - intensity: Brightness/visibility of noise (default: 1.2)
    ///   - density: How dense the noise particles are (default: 1.0)
    ///   - trailHeight: Height of the trail area for fade calculation
    func staticNoise(
        time: Float,
        intensity: Float = 1.2,
        density: Float = 1.0,
        trailHeight: Float = 100.0
    ) -> some View {
        modifier(StaticNoiseEffect(
            time: time,
            intensity: intensity,
            density: density,
            trailHeight: trailHeight
        ))
=======
    /// Applies color inversion effect
    /// - Parameter intensity: Inversion intensity from 0.0 (no inversion) to 1.0 (full inversion)
    func colorInversion(intensity: Float = 1.0) -> some View {
        modifier(ColorInversionEffect(intensity: intensity))
>>>>>>> Stashed changes
    }
}
