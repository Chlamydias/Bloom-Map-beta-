//
//  CRTDistortionLineOverlay.swift
//  Bloom Map
//
//  CRT distortion effect with trailing static and chromatic aberration
//  NOTE: DistortionLineSettings struct is defined in UIOverlayView.swift
//

import SwiftUI

// MARK: - CRT Distortion Line Overlay
struct CRTDistortionLineOverlay: View {
    let speed: Double
    let distortionHeight: CGFloat
    let distortionIntensity: CGFloat
    let staticTrailHeight: CGFloat
    let staticIntensity: Double
    let staticDensity: Double
    let chromaticAberrationEnabled: Bool
    let chromaticStrength: Float
    let chromaticOffset: CGPoint
    let blurRadius: CGFloat
    let blurHeight: CGFloat
    
    init(
        speed: Double = Constants.CRTEffects.distortionSpeed,
        height: CGFloat = Constants.CRTEffects.distortionHeight,
        intensity: CGFloat = Constants.CRTEffects.distortionIntensity,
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
        self.speed = speed
        self.distortionHeight = height
        self.distortionIntensity = intensity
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
            TimelineView(.animation) { timeline in
                let progress = calculateProgress(from: timeline.date)
                let currentY = calculateYPosition(
                    progress: progress,
                    screenHeight: geometry.size.height
                )
                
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
                    blurHeight: blurHeight
                )
                .allowsHitTesting(false)
            }
        }
        .ignoresSafeArea()
    }
    
    /// Calculates the progress through the animation cycle (0.0 to 1.0)
    private func calculateProgress(from date: Date) -> Double {
        return date.timeIntervalSinceReferenceDate
            .truncatingRemainder(dividingBy: speed) / speed
    }
    
    /// Calculates the Y position based on progress and screen height
    private func calculateYPosition(progress: Double, screenHeight: CGFloat) -> CGFloat {
        let startY: CGFloat = -distortionHeight
        let endY: CGFloat = screenHeight + distortionHeight
        return startY + (CGFloat(progress) * (endY - startY))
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
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Static trail ABOVE the scan line (trails as it moves down)
                StaticTrail(
                    trailHeight: staticTrailHeight,
                    intensity: staticIntensity,
                    density: staticDensity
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
struct StaticTrail: View {
    let trailHeight: CGFloat
    let intensity: Double
    let density: Double
    
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.05)) { timeline in
            Canvas { context, size in
                let now = timeline.date.timeIntervalSinceReferenceDate
                
                // Adjust step size based on density (higher density = smaller steps)
                let stepX = 4.0 / density
                let stepY = 2.0 / density
                
                // Create static noise pattern
                for y in stride(from: 0, to: size.height, by: stepY) {
                    // Calculate fade based on distance from scan line
                    // y=0 is top (furthest), y=size.height is bottom (at scan line)
                    let fadeProgress = y / size.height
                    // Densest at bottom (near scan line)
                    let alpha = fadeProgress * 0.15 * intensity
                    
                    for x in stride(from: 0, to: size.width, by: stepX) {
                        // Generate pseudo-random value based on position and time
                        let seed = (x * 12.9898 + y * 78.233 + now * 43758.5453)
                        let noise = sin(seed).truncatingRemainder(dividingBy: 1.0)
                        
                        // Threshold controls how much static appears
                        let threshold = 0.5 - (density * 0.2)
                        
                        if abs(noise) > threshold {
                            let brightness = abs(noise)
                            let color = Color.crtGreen.opacity(brightness * alpha)
                            
                            let rect = CGRect(x: x, y: y, width: 3, height: 2)
                            context.fill(Path(rect), with: .color(color))
                        }
                    }
                }
            }
        }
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

// MARK: - Color Inversion Mask
/// Reveals color inversion effect above the scan line (trailing behind it)
struct ColorInversionMask: View {
    let position: CGFloat
    let effectHeight: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            .clear,
                            .black.opacity(0.1),
                            .black.opacity(0.4),
                            .black.opacity(0.7),
                            .black.opacity(1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: geometry.size.width, height: effectHeight)
                .position(
                    x: geometry.size.width / 2,
                    // Position so the bottom edge (full opacity) is at the scan line
                    // and the effect extends upward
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

// MARK: - View Extension for Easy Application
extension View {
    /// Applies CRT distortion line effect using a settings object (PREFERRED)
    func crtDistortionLine(settings: DistortionLineSettings) -> some View {
        crtDistortionLine(
            speed: settings.speed,
            height: settings.height,
            intensity: settings.intensity,
            staticTrailHeight: settings.staticTrailHeight,
            staticIntensity: settings.staticIntensity,
            staticDensity: settings.staticDensity,
            chromaticAberrationEnabled: settings.chromaticEnabled,
            chromaticStrength: settings.chromaticStrength,
            chromaticOffset: settings.chromaticOffset,
            blurRadius: settings.blurRadius,
            blurHeight: settings.blurHeight,
            intenseEffectsHeight: settings.intenseEffectsHeight,
            horizontalChromaticStrength: settings.horizontalChromaticStrength,
            contrastIntensity: settings.contrastIntensity,
            colorInversionEnabled: settings.colorInversionEnabled,
            colorInversionHeight: settings.colorInversionHeight,
            colorInversionIntensity: settings.colorInversionIntensity
        )
    }
    
    /// Applies CRT distortion line effect with trailing static and optional chromatic aberration
    func crtDistortionLine(
        speed: Double = Constants.CRTEffects.distortionSpeed,
        height: CGFloat = Constants.CRTEffects.distortionHeight,
        intensity: CGFloat = Constants.CRTEffects.distortionIntensity,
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
        blurHeight: CGFloat = Constants.CRTEffects.blurHeight,
        intenseEffectsHeight: CGFloat = Constants.CRTEffects.intenseEffectsHeight,
        horizontalChromaticStrength: Float = Constants.CRTEffects.horizontalChromaticStrength,
        contrastIntensity: Float = Constants.CRTEffects.contrastIntensity,
        colorInversionEnabled: Bool = false,
        colorInversionHeight: CGFloat = 100,
        colorInversionIntensity: Float = 1.0
    ) -> some View {
        ZStack {
            // Original content (always visible)
            self
            
            // Consolidated TimelineView for all effects
            TimelineView(.animation) { timeline in
                let progress = (timeline.date.timeIntervalSinceReferenceDate
                    .truncatingRemainder(dividingBy: speed) / speed)
                let startY: CGFloat = -height
                let endY: CGFloat = UIScreen.main.bounds.height + height
                let currentY = startY + (CGFloat(progress) * (endY - startY))
                
                ZStack {
                    // Blurred version of content (masked to only show where trail is)
                    self
                        .blur(radius: blurRadius)
                        .mask(BlurMaskShape(position: currentY, blurHeight: blurHeight))
                        .allowsHitTesting(false)
                    
                    // Color inversion layer (applied around the scan line)
                    if colorInversionEnabled {
                        self
                            .colorInversion(intensity: colorInversionIntensity)
                            .mask(ColorInversionMask(position: currentY, effectHeight: colorInversionHeight))
                            .allowsHitTesting(false)
                    }
                    
                    // Intense effects layer (chromatic aberration + contrast) near scan line
                    self
                        .horizontalChromaticAberration(strength: horizontalChromaticStrength)
                        .extremeContrast(intensity: contrastIntensity)
                        .mask(IntenseEffectsMask(position: currentY, effectHeight: intenseEffectsHeight))
                        .allowsHitTesting(false)
                }
            }
            
            // CRT effects overlay (static, scan line, etc.)
            CRTDistortionLineOverlay(
                speed: speed,
                height: height,
                intensity: intensity,
                staticTrailHeight: staticTrailHeight,
                staticIntensity: staticIntensity,
                staticDensity: staticDensity,
                chromaticAberrationEnabled: chromaticAberrationEnabled,
                chromaticStrength: chromaticStrength,
                chromaticOffset: chromaticOffset,
                blurRadius: blurRadius,
                blurHeight: blurHeight
            )
        }
    }
}
