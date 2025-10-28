//
//  CRTDistortionLine.swift
//  Bloom Map
//
//  Created for CRT distortion effect with trailing static and chromatic aberration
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
        speed: Double = 4.0,
        height: CGFloat = 40,
        intensity: CGFloat = 8,
        staticTrailHeight: CGFloat = 100,
        staticIntensity: Double = 0.6,
        staticDensity: Double = 0.5,
        chromaticAberrationEnabled: Bool = false,
        chromaticStrength: Float = 2.0,
        chromaticOffset: CGPoint = CGPoint(x: 1.0, y: 0.5),
        blurRadius: CGFloat = 8.0,
        blurHeight: CGFloat = 150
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
                let progress = (timeline.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: speed) / speed)
                // Start above screen, end below screen for full travel
                let startY: CGFloat = -distortionHeight
                let endY: CGFloat = geometry.size.height + distortionHeight
                let currentY = startY + (CGFloat(progress) * (endY - startY))
                
                // Just the distortion band, no extra glow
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
                .position(x: geometry.size.width / 2, y: position - (staticTrailHeight / 2))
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
                        strength: chromaticStrength * 0.5, // Reduced for glow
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
                        strength: chromaticStrength * 0.05, // Enhanced for scan line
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
                    // y=0 is top (furthest from scan line), y=size.height is bottom (at scan line)
                    let fadeProgress = y / size.height
                    let alpha = fadeProgress * 0.15 * intensity // Densest at bottom (near scan line)
                    
                    for x in stride(from: 0, to: size.width, by: stepX) {
                        // Generate pseudo-random value based on position and time
                        let seed = (x * 12.9898 + y * 78.233 + now * 43758.5453)
                        let noise = sin(seed).truncatingRemainder(dividingBy: 1.0)
                        
                        // Threshold controls how much static appears
                        let threshold = 0.5 - (density * 0.2)
                        
                        if abs(noise) > threshold {
                            let brightness = abs(noise)
                            let color = Color.green.opacity(brightness * alpha)
                            
                            let rect = CGRect(x: x, y: y, width: 3, height: 2)
                            context.fill(Path(rect), with: .color(color))
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Chromatic Aberration Helper Extension
extension View {
    @ViewBuilder
    func conditionalChromaticAberration(
        enabled: Bool,
        strength: Float,
        offset: CGPoint
    ) -> some View {
        if enabled {
            // Use reasonable maxSampleOffset - enough for the effect but not huge
            // Chromatic aberration typically needs 2-3x the strength value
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

// MARK: - Blur Mask Shape (for revealing blurred content)
struct BlurMaskShape: View {
    let position: CGFloat
    let blurHeight: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            .clear,                    // Very top: no blur
                            .black.opacity(0.2),       // Mid-top: slight blur
                            .black.opacity(0.5),       // Mid: moderate blur
                            .black.opacity(0.8),       // Bottom before line: lots of blur
                            .black.opacity(1.0)        // At the line: maximum blur
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: geometry.size.width, height: blurHeight)
                // Position so the BOTTOM of the blur area is exactly at the scan line
                .position(x: geometry.size.width / 2, y: position - (blurHeight / 2))
        }
    }
}

// MARK: - Intense Effects Mask (for chromatic aberration and contrast near scan line)
struct IntenseEffectsMask: View {
    let position: CGFloat
    let effectHeight: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            .clear,                     // Far from line: no effect
                            .black.opacity(0.0),        // Starting to appear
                            .black.opacity(0.3),        // Getting stronger
                            .black.opacity(0.5),        // Near line: extreme effect
                            .black.opacity(1.0)         // At line: extreme effect
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: geometry.size.width, height: effectHeight)
                // Position so the BOTTOM is at the scan line
                .position(x: geometry.size.width / 2, y: position - (effectHeight / 2))
        }
    }
}

// MARK: - Extension for Easy Application
extension View {
    /// Applies CRT distortion line effect with trailing static and optional chromatic aberration
    /// - Parameters:
    ///   - speed: Speed of the scan line (higher = faster)
    ///   - height: Height of the distortion band
    ///   - intensity: Intensity of the distortion effect
    ///   - staticTrailHeight: Height of the static trail behind the scan line
    ///   - staticIntensity: Opacity/intensity of the static (0.0 to 1.0)
    ///   - staticDensity: Density of static particles (0.0 to 1.0, higher = more dense)
    ///   - chromaticAberrationEnabled: Enable chromatic aberration effect
    ///   - chromaticStrength: Strength of chromatic aberration (2.0 = subtle, 5.0 = strong)
    ///   - chromaticOffset: Direction offset for RGB split (default: x=1.0, y=0.5)
    ///   - blurRadius: Radius of the blur effect applied under the trail (default: 8.0)
    ///   - blurHeight: Height of the blur area under the trail (default: 150)
    ///   - intenseEffectsHeight: Height of the intense effects area near scan line (default: 120)
    ///   - horizontalChromaticStrength: Strength of horizontal chromatic aberration near scan line (default: 8.0)
    ///   - contrastIntensity: Intensity of contrast boost near scan line (default: 2.5)
    func crtDistortionLine(
        speed: Double = 4.0,
        height: CGFloat = 40,
        intensity: CGFloat = 8,
        staticTrailHeight: CGFloat = 100,
        staticIntensity: Double = 0.6,
        staticDensity: Double = 0.5,
        chromaticAberrationEnabled: Bool = false,
        chromaticStrength: Float = 2.0,
        chromaticOffset: CGPoint = CGPoint(x: 1.0, y: 0.5),
        blurRadius: CGFloat = 8.0,
        blurHeight: CGFloat = 150,
        intenseEffectsHeight: CGFloat = 120,
        horizontalChromaticStrength: Float = 8.0,
        contrastIntensity: Float = 2.5
    ) -> some View {
        ZStack {
            // Original content (always visible)
            self
            
            // Blurred version of content (masked to only show where trail is)
            TimelineView(.animation) { timeline in
                let progress = (timeline.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: speed) / speed)
                let startY: CGFloat = -height
                let endY: CGFloat = UIScreen.main.bounds.height + height
                let currentY = startY + (CGFloat(progress) * (endY - startY))
                
                self
                    .blur(radius: blurRadius)
                    .mask(
                        BlurMaskShape(position: currentY, blurHeight: blurHeight)
                    )
                    .allowsHitTesting(false)
            }
            
            // Intense effects layer (chromatic aberration + contrast) near scan line
            TimelineView(.animation) { timeline in
                let progress = (timeline.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: speed) / speed)
                let startY: CGFloat = -height
                let endY: CGFloat = UIScreen.main.bounds.height + height
                let currentY = startY + (CGFloat(progress) * (endY - startY))
                
                self
                    .horizontalChromaticAberration(strength: horizontalChromaticStrength)
                    .extremeContrast(intensity: contrastIntensity)
                    .mask(
                        IntenseEffectsMask(position: currentY, effectHeight: intenseEffectsHeight)
                    )
                    .allowsHitTesting(false)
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
