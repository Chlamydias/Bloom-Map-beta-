//
//  CRTDistortionLineOverlay.swift
//  Bloom Map
//
//  CRT distortion effect with trailing static and chromatic aberration
//

import SwiftUI

// MARK: - CRT Distortion Line Overlay
struct CRTDistortionLineOverlay: View {
    @ObservedObject var animationCoordinator: AnimationCoordinator
    let distortionHeight: CGFloat
    let staticTrailHeight: CGFloat
    let staticIntensity: Double
    let staticDensity: Double
    let chromaticAberrationEnabled: Bool
    let chromaticStrength: Float
    let chromaticOffset: CGPoint
    let blurRadius: CGFloat
    let blurHeight: CGFloat

    init(
        animationCoordinator: AnimationCoordinator,
        height: CGFloat = Constants.CRTEffects.distortionHeight,
        staticTrailHeight: CGFloat = Constants.CRTEffects.staticTrailHeight,
        staticIntensity: Double = Constants.CRTEffects.staticIntensity,
        staticDensity: Double = Constants.CRTEffects.staticDensity,
        chromaticAberrationEnabled: Bool = false,
        chromaticStrength: Float = Constants.CRTEffects.horizontalChromaticStrength,
        chromaticOffset: CGPoint = CGPoint(
            x: Constants.CRTEffects.chromaticOffsetX,
            y: Constants.CRTEffects.chromaticOffsetY
        ),
        blurRadius: CGFloat = Constants.CRTEffects.blurRadius,
        blurHeight: CGFloat = Constants.CRTEffects.blurHeight
    ) {
        self.animationCoordinator = animationCoordinator
        self.distortionHeight = height
        self.staticTrailHeight = staticTrailHeight
        self.staticIntensity = staticIntensity
        self.staticDensity = staticDensity
        self.chromaticAberrationEnabled = chromaticAberrationEnabled
        self.chromaticStrength = chromaticStrength
        self.chromaticOffset = chromaticOffset
        self.blurRadius = blurRadius
        self.blurHeight = blurHeight
    }

    var body: some View {
        GeometryReader { geometry in
            let currentY = animationCoordinator.distortionY(for: geometry.size.height)

            DistortionBand(
                position: currentY,
                height: distortionHeight,
                screenHeight: geometry.size.height,
                staticTrailHeight: staticTrailHeight,
                staticIntensity: staticIntensity,
                staticDensity: staticDensity,
                chromaticAberrationEnabled: chromaticAberrationEnabled,
                chromaticStrength: chromaticStrength,
                chromaticOffset: chromaticOffset,
                blurRadius: blurRadius,
                blurHeight: blurHeight,
                effectTime: animationCoordinator.effectTime
            )
            .allowsHitTesting(false)
        }
        .ignoresSafeArea()
    }
}

// MARK: - Distortion Band Shape
struct DistortionBand: View {
    let position: CGFloat
    let height: CGFloat
    let screenHeight: CGFloat
    let staticTrailHeight: CGFloat
    let staticIntensity: Double
    let staticDensity: Double
    let chromaticAberrationEnabled: Bool
    let chromaticStrength: Float
    let chromaticOffset: CGPoint
    let blurRadius: CGFloat
    let blurHeight: CGFloat
    let effectTime: Float

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Static trail ABOVE the scan line (trails as it moves down)
                StaticTrail(
                    trailHeight: staticTrailHeight,
                    intensity: staticIntensity,
                    density: staticDensity,
                    effectTime: effectTime
                )
                .frame(width: geometry.size.width, height: staticTrailHeight)
                .position(
                    x: geometry.size.width / 2,
                    y: position - (staticTrailHeight / 2)
                )
                .blendMode(.screen)
                .conditionalChromaticAberration(
                    enabled: chromaticAberrationEnabled,
                    strength: chromaticStrength,
                    offset: chromaticOffset
                )

                // Glow just before the scan line
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [
                                .red.opacity(0.05),
                                .red.opacity(0.03),
                                .clear,
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: geometry.size.width, height: 25)
                    .position(x: geometry.size.width / 2, y: position + 12)
                    .blur(radius: 8)
                    .blendMode(.plusLighter)
                    .conditionalChromaticAberration(
                        enabled: chromaticAberrationEnabled,
                        strength: chromaticStrength * 0.5,
                        offset: chromaticOffset
                    )

                // Very thin scan line
                Rectangle()
                    .fill(.white.opacity(0.2))
                    .frame(width: geometry.size.width, height: 1)
                    .position(x: geometry.size.width / 2, y: position)
                    .blendMode(.plusLighter)
                    .conditionalChromaticAberration(
                        enabled: chromaticAberrationEnabled,
                        strength: chromaticStrength * 0.05,
                        offset: chromaticOffset
                    )
            }
        }
    }
}

// MARK: - Static Trail Effect
/// GPU-accelerated static noise effect using Metal shader
/// Replaces the expensive Canvas-based implementation
struct StaticTrail: View {
    let trailHeight: CGFloat
    let intensity: Double
    let density: Double
    let effectTime: Float

    var body: some View {
        // Use a simple rectangle with the staticNoise shader applied
        // The shader handles all the noise generation on the GPU
        Rectangle()
            .fill(Color.clear)
            .staticNoise(
                time: effectTime,
                intensity: Float(intensity),
                density: Float(density),
                trailHeight: Float(trailHeight)
            )
    }
}

// MARK: - Blur Mask Shape
/// Reveals blurred content in a gradient around the scan line
struct BlurMaskShape: View {
    let position: CGFloat
    let blurHeight: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            .clear,
                            .black.opacity(0.2),
                            .black.opacity(0.5),
                            .black.opacity(0.8),
                            .black.opacity(1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: geometry.size.width, height: blurHeight)
                .position(
                    x: geometry.size.width / 2,
                    y: position - (blurHeight / 2)
                )
        }
    }
}

// MARK: - Intense Effects Mask
/// Reveals intense effects (chromatic aberration and contrast) near scan line
struct IntenseEffectsMask: View {
    let position: CGFloat
    let effectHeight: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            .clear,
                            .black.opacity(0.0),
                            .black.opacity(0.3),
                            .black.opacity(0.5),
                            .black.opacity(1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: geometry.size.width, height: effectHeight)
                .position(
                    x: geometry.size.width / 2,
                    y: position - (effectHeight / 2)
                )
        }
    }
}

// MARK: - Chromatic Aberration Helper Extension
extension View {
    /// Conditionally applies chromatic aberration effect
    @ViewBuilder
    func conditionalChromaticAberration(
        enabled: Bool,
        strength: Float,
        offset: CGPoint
    ) -> some View {
        if enabled {
            let maxOffset = CGFloat(strength) * 3.0 + 10
            self.layerEffect(
                ShaderLibrary.chromaticAberration(
                    .float(strength),
                    .float2(Float(offset.x), Float(offset.y))
                ),
                maxSampleOffset: CGSize(width: maxOffset, height: maxOffset)
            )
        } else {
            self
        }
    }
}

// NOTE: The crtDistortionLine view extension was removed as part of the
// AnimationCoordinator refactoring. Use CRTDistortionLineOverlay directly
// with an AnimationCoordinator instance instead.
