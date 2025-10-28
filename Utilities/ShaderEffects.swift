//
//  ChromaticAberrationEffect.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Chromatic Aberration Effect
struct ChromaticAberrationEffect: ViewModifier {
    let strength: Float
    let pitch: Double
    let roll: Double
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            // Convert pitch and roll to offset direction (reduced multiplier for subtlety)
            let offsetX = Float(roll * 2.0)
            let offsetY = Float(pitch * 2.0)
            
            // Use reasonable maxSampleOffset - enough for the effect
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
    func chromaticAberration(strength: Float = 0.5, pitch: Double = 0, roll: Double = 0) -> some View {
        modifier(ChromaticAberrationEffect(strength: strength, pitch: pitch, roll: roll))
    }
}
// MARK: - Phosphor Glow Effect
struct PhosphorGlowEffect: ViewModifier {
    let intensity: Float
    let brightness: Float
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            // Phosphor glow uses a 5x5 kernel, needs reasonable offset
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
    func phosphorGlow(intensity: Float = 1, brightness: Float = 1) -> some View {
        modifier(PhosphorGlowEffect(intensity: intensity, brightness: brightness))
    }
}

// MARK: - CRT Scanline Effect
struct CRTScanlinesEffect: ViewModifier {
    let lineHeight: Float
    let intensity: Float
    @State private var startTime = Date()
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            let time = startTime  // Capture the value before the closure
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
    func crtScanlines(lineHeight: Float = 3.0, intensity: Float = 0.3) -> some View {
        modifier(CRTScanlinesEffect(lineHeight: lineHeight, intensity: intensity))
    }
}

// MARK: - CRT Combined Effect (Scanlines + Vignette + Noise)
struct CRTCombinedEffect: ViewModifier {
    let lineHeight: Float
    let scanlineIntensity: Float
    let curvature: Float
    @State private var startTime = Date()
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            let time = startTime  // Capture the value before the closure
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
    func crtCombined(lineHeight: Float = 3.0, scanlineIntensity: Float = 0.25, curvature: Float = 1.0) -> some View {
        modifier(CRTCombinedEffect(lineHeight: lineHeight, scanlineIntensity: scanlineIntensity, curvature: curvature))
    }
}

// MARK: - Horizontal Chromatic Aberration Effect (for scan line)
struct HorizontalChromaticAberrationEffect: ViewModifier {
    let strength: Float
    
    func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            // Use reasonable maxSampleOffset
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
    func horizontalChromaticAberration(strength: Float = 5.0) -> some View {
        modifier(HorizontalChromaticAberrationEffect(strength: strength))
    }
}

// MARK: - Extreme Contrast Effect (for scan line)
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
    func extremeContrast(intensity: Float = 2.0) -> some View {
        modifier(ExtremeContrastEffect(intensity: intensity))
    }
}

