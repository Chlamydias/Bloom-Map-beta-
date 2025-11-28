//
//  UIOverlayView.swift
//  Bloom Map
//
//  UI overlay containing all interface elements (key, top bar, level menu, zoom debug, scanlines)
//

import SwiftUI

// MARK: - UI Overlay View
/// Contains all UI elements that overlay the map view
struct UIOverlayView: View {
    // MARK: - Required Bindings
    @Binding var currentFloor: Int
    @Binding var showIndex: Bool
    @Binding var zoomScale: CGFloat
    
    // MARK: - Required Objects
    @ObservedObject var motionManager: MotionManager
<<<<<<< Updated upstream
    @ObservedObject var animationCoordinator: AnimationCoordinator
=======
>>>>>>> Stashed changes
    let haptic: UIImpactFeedbackGenerator
    
    // MARK: - Callbacks
    let onSelectLevelPressed: () -> Void
    let onResetZoom: () -> Void
    
    // MARK: - Customization Properties
    
    // Map key customization
    var mapKeyStrokeWidth: CGFloat = 4
    var mapKeyHorizontalOffset: CGFloat = 16
    var mapKeyVerticalOffset: CGFloat = 16
    
<<<<<<< Updated upstream
=======
    // Zoom debug view customization
    var zoomDebugStrokeWidth: CGFloat = 4
    var zoomDebugHorizontalOffset: CGFloat = 18
    var zoomDebugVerticalOffset: CGFloat = 14
    
>>>>>>> Stashed changes
    // Main border customization
    var mainBorderWidth: CGFloat = 4
    var mainBorderCornerRadius: CGFloat = 30
    
    // Bottom bar customization
    var bottomBarStrokeWidth: CGFloat = 4
    var bottomBarVerticalOffset: CGFloat = 0
    
    // MARK: - Top Bar Customization
    
    // Top bar text customization
    var topBarTextSize: CGFloat = Constants.Typography.titleSize
    var topBarTextKerning: CGFloat = Constants.Typography.titleKerning
    var topBarTextWeight: Font.Weight = Constants.Typography.heavyWeight
    var topBarTextLeadingPadding: CGFloat = 24
    var topBarTextTrailingPadding: CGFloat = 24
    var topBarTextVerticalPadding: CGFloat = 8
    var topBarTextHeight: CGFloat = 48
    
    // Top bar glyph customization
    var topBarGlyphSize: CGFloat = 18
    var topBarGlyphWeight: Font.Weight = .heavy
    var topBarGlyphLeadingPadding: CGFloat = 0
    var topBarGlyphTrailingPadding: CGFloat = 0
    var topBarGlyphVerticalPadding: CGFloat = 8
    var topBarGlyphWidth: CGFloat = 48
    var topBarGlyphHeight: CGFloat = 48
    
    // MARK: - CRT Effect Settings
    
    /// Uniform CRT effect settings applied to all UI elements
    var crtSettings = CRTEffectSettings()
    
    // MARK: - Body
    
    var body: some View {
        // Apply CRT effects using drawingGroup for proper layering
        ZStack {
            // Base UI content (fills, strokes, text all rendered)
            uiContent
                .ignoresSafeArea()
<<<<<<< Updated upstream
=======
            
            // Animated distortion line overlay (only affects strokes, not fills)
            if crtSettings.distortionLine.enabled {
                uiContentStrokesOnly
                    .ignoresSafeArea()
                    .crtDistortionLine(settings: crtSettings.distortionLine)
            }
>>>>>>> Stashed changes
        }
        // CRT Scanlines overlay (applied to everything)
        .overlay {
            if crtSettings.enableScanlines {
<<<<<<< Updated upstream
                CRTScanlinesOverlay(animationCoordinator: animationCoordinator)
            }
        }
        // Animated distortion line overlay
        .overlay {
            if crtSettings.distortionLine.enabled {
                CRTDistortionLineOverlay(
                    animationCoordinator: animationCoordinator,
                    height: crtSettings.distortionLine.height,
                    staticTrailHeight: crtSettings.distortionLine.staticTrailHeight,
                    staticIntensity: crtSettings.distortionLine.staticIntensity,
                    staticDensity: crtSettings.distortionLine.staticDensity,
                    chromaticAberrationEnabled: crtSettings.distortionLine.chromaticEnabled,
                    chromaticStrength: crtSettings.distortionLine.chromaticStrength,
                    chromaticOffset: crtSettings.distortionLine.chromaticOffset,
                    blurRadius: crtSettings.distortionLine.blurRadius,
                    blurHeight: crtSettings.distortionLine.blurHeight
                )
=======
                CRTScanlinesOverlay()
>>>>>>> Stashed changes
            }
        }
        // Main border overlay (with chromatic aberration matching UI elements)
        .overlay {
            RoundedRectangle(cornerRadius: mainBorderCornerRadius)
                .strokeBorder(Color.coralRed, lineWidth: mainBorderWidth)
                .ignoresSafeArea()
                .horizontalChromaticAberration(strength: crtSettings.borderChromaticStrength)
                .modifier(
                    TightIntenseChromaticAberrationModifier(
                        motionManager: motionManager,
                        chromaticStrength: crtSettings.borderChromaticStrength,
                        contrastIntensity: crtSettings.borderContrastIntensity
                    )
                )
        }
    }
    
<<<<<<< Updated upstream
=======
    // MARK: - Strokes-Only Content
    
    /// UI content with fills made transparent - only shows strokes and text
    /// This is achieved by rendering the content twice and using blend modes
    private var uiContentStrokesOnly: some View {
        uiContent
            // Make this layer use the "difference" blend to subtract fills
            .drawingGroup()
    }
    
>>>>>>> Stashed changes
    // MARK: - UI Content
    
    /// All UI elements without CRT effects (effects applied uniformly at the parent level)
    private var uiContent: some View {
        ZStack {
            // Top navigation bar with floor name
            TopBar(
                currentFloor: currentFloor,
                motionManager: motionManager,
                onTap: {
                    showIndex.toggle()
                },
                verticalOffset: -2,
                cornerRadius: 8,
                textSize: topBarTextSize,
                textKerning: topBarTextKerning,
                textWeight: topBarTextWeight,
                textLeadingPadding: topBarTextLeadingPadding,
                textTrailingPadding: topBarTextTrailingPadding,
                textVerticalPadding: topBarTextVerticalPadding,
                textHeight: topBarTextHeight,
                glyphSize: topBarGlyphSize,
                glyphWeight: topBarGlyphWeight,
                glyphLeadingPadding: topBarGlyphLeadingPadding,
                glyphTrailingPadding: topBarGlyphTrailingPadding,
                glyphVerticalPadding: topBarGlyphVerticalPadding,
                glyphWidth: topBarGlyphWidth,
                glyphHeight: topBarGlyphHeight
            )
            
            // Index overlay
            if showIndex {
                IndexView(
                    isPresented: $showIndex,
                    currentFloor: $currentFloor,
                    haptic: haptic
                )
            }
            
            // Map key (hidden when index is shown)
            if !showIndex {
                VStack {
                    HStack {
                        MapKey(
                            strokeWidth: mapKeyStrokeWidth,
                            horizontalOffset: mapKeyHorizontalOffset,
                            verticalOffset: mapKeyVerticalOffset
                        )
                        Spacer()
                    }
                    Spacer()
                }
            }
            
            // Zoom level debug display - positioned independently in top-right
            if !showIndex {
                HStack {
                    Spacer()
                    VStack {
<<<<<<< Updated upstream
                        ZoomDebugView(zoomScale: zoomScale)
                            .onTapGesture {
                                onResetZoom()
                            }
=======
                        ZoomDebugView(
                            zoomScale: zoomScale,
                            strokeWidth: zoomDebugStrokeWidth,
                            horizontalOffset: zoomDebugHorizontalOffset,
                            verticalOffset: zoomDebugVerticalOffset
                        )
                        .onTapGesture {
                            onResetZoom()
                        }
>>>>>>> Stashed changes
                        Spacer()
                    }
                }
            }
        }
    }
}

// MARK: - Conditional Chromatic Aberration Modifier
/// Conditionally applies chromatic aberration based on the affectFills setting
struct ConditionalChromaticAberration: ViewModifier {
    let enabled: Bool
    let strength: Float
    let pitch: Double
    let roll: Double
    let motionManager: MotionManager
    let reducedIntensity: Bool
    
    func body(content: Content) -> some View {
        if enabled {
            content
                .chromaticAberration(
                    strength: strength,
                    pitch: pitch,
                    roll: roll
                )
                .modifier(
                    IntenseChromaticAberrationModifier(
<<<<<<< Updated upstream
                        animationCoordinator: AnimationCoordinator(),
=======
                        motionManager: motionManager,
>>>>>>> Stashed changes
                        reducedIntensity: reducedIntensity
                    )
                )
        } else {
            content
        }
    }
}

<<<<<<< Updated upstream
// MARK: - Tight Intense Chromatic Aberration Modifier
/// ViewModifier that creates an intense chromatic aberration effect with custom parameters
/// This variant allows customization of chromatic strength and contrast intensity
struct TightIntenseChromaticAberrationModifier: ViewModifier {
    @ObservedObject var motionManager: MotionManager
    let chromaticStrength: Float
    let contrastIntensity: Float

    func body(content: Content) -> some View {
        content
            .horizontalChromaticAberration(strength: chromaticStrength)
            .extremeContrast(intensity: contrastIntensity)
    }
}

=======
>>>>>>> Stashed changes
// MARK: - Distortion Line Settings
/// Settings for the animated distortion line effect
struct DistortionLineSettings {
    var enabled: Bool = true
    var speed: Double = Constants.CRTEffects.distortionSpeed
    var height: CGFloat = Constants.CRTEffects.distortionHeight
    var intensity: CGFloat = Constants.CRTEffects.distortionIntensity
    
    // Static trail
    var staticTrailHeight: CGFloat = Constants.CRTEffects.staticTrailHeight
    var staticIntensity: Double = Constants.CRTEffects.staticIntensity
    var staticDensity: Double = Constants.CRTEffects.staticDensity
    
    // Chromatic aberration
    var chromaticEnabled: Bool = false
    var chromaticStrength: Float = Constants.CRTEffects.horizontalChromaticStrength
    var chromaticOffset: CGPoint = CGPoint(
        x: Constants.CRTEffects.chromaticOffsetX,
        y: Constants.CRTEffects.chromaticOffsetY
    )
    
    // Blur (disabled by default)
    var blurRadius: CGFloat = 0
    var blurHeight: CGFloat = 0
    
    // Intense RGB separation band (as line passes over UI) - disabled
    var intenseEffectsHeight: CGFloat = 0
    var horizontalChromaticStrength: Float = 0
    var contrastIntensity: Float = 0
    
    // Color inversion effect
    var colorInversionEnabled: Bool = false
    var colorInversionHeight: CGFloat = 100
    var colorInversionIntensity: Float = 1.0
}

// MARK: - CRT Effect Settings
/// Configurable settings for CRT effects applied to the UI overlay
struct CRTEffectSettings {
    // MARK: - Chromatic Aberration
    /// Whether chromatic aberration should affect fills (backgrounds) or only strokes and text
    var affectFills: Bool = false
    
    /// Base chromatic aberration strength for all UI elements
    var chromaticAberrationStrength: Float = Constants.CRTEffects.chromaticAberrationStrength
    
    /// Whether to use reduced intensity for the intense chromatic aberration modifier
    var useReducedIntensity: Bool = true
    
    // MARK: - Distortion Line
    var distortionLine = DistortionLineSettings()
    
    // MARK: - Main Border Effects
    /// Chromatic aberration strength for the main border
    var borderChromaticStrength: Float = 1.5
    
    /// Contrast intensity for the main border
    var borderContrastIntensity: Float = 2.0
    
    // MARK: - Presets
    
    /// Default CRT settings (current configuration)
    /// RGB separation affects only strokes and text, not fills
    static var standard: CRTEffectSettings {
        var settings = CRTEffectSettings()
        settings.affectFills = false // Only affect strokes and text
        settings.distortionLine.enabled = false // Disabled by default (no blur/glow)
        return settings
    }
    
    /// Subtle CRT effects (reduced intensity)
    /// RGB separation affects only strokes and text, not fills
    static var subtle: CRTEffectSettings {
        var settings = CRTEffectSettings()
        settings.affectFills = false // Only affect strokes and text
        
        // Base chromatic aberration applied to ALL UI elements (buttons, bars, overlays)
        settings.chromaticAberrationStrength = 1.0
        settings.useReducedIntensity = true
        
        // Configure distortion line
        settings.distortionLine.intensity = 50
        settings.distortionLine.staticIntensity = 0.6
        settings.distortionLine.chromaticStrength = 25.0
        settings.distortionLine.intenseEffectsHeight = 75
        settings.distortionLine.horizontalChromaticStrength = 1.5
        settings.distortionLine.contrastIntensity = 1.5
        
        // Border effects
        settings.borderChromaticStrength = 1.0
        settings.borderContrastIntensity = 1.5
        
        return settings
    }
    
    /// Intense CRT effects (maximum distortion)
    /// RGB separation affects only strokes and text, not fills
    static var intense: CRTEffectSettings {
        var settings = CRTEffectSettings()
        settings.affectFills = false // Only affect strokes and text
        
        // Base chromatic aberration
        settings.chromaticAberrationStrength = 1
        settings.useReducedIntensity = false
        
        // Configure distortion line
        settings.distortionLine.intensity = 5
        settings.distortionLine.staticIntensity = 1
        settings.distortionLine.chromaticStrength = 75.0
        settings.distortionLine.intenseEffectsHeight = 150
        settings.distortionLine.horizontalChromaticStrength = 10
        settings.distortionLine.contrastIntensity = 4.0
        
        // Border effects
        settings.borderChromaticStrength = 2
        settings.borderContrastIntensity = 4.0
        
        return settings
    }
    
    /// Clean look with minimal CRT effects
    /// RGB separation affects only strokes and text, not fills
    static var minimal: CRTEffectSettings {
        var settings = CRTEffectSettings()
        settings.affectFills = false // Only affect strokes and text
        settings.chromaticAberrationStrength = 0.5
        settings.useReducedIntensity = true
        
        // Configure distortion line
        settings.distortionLine.enabled = false
        settings.distortionLine.intensity = 20
        settings.distortionLine.staticIntensity = 0.3
        settings.distortionLine.intenseEffectsHeight = 50
        settings.distortionLine.horizontalChromaticStrength = 10.0
        settings.distortionLine.contrastIntensity = 1.0
        
        // Border effects
        settings.borderChromaticStrength = 0.5
        settings.borderContrastIntensity = 1.0
        
        return settings
    }
    
    /// No CRT effects (for testing or accessibility)
    static var none: CRTEffectSettings {
        var settings = CRTEffectSettings()
        settings.affectFills = false // Not relevant when all effects are disabled
        settings.chromaticAberrationStrength = 0
        settings.useReducedIntensity = false
        settings.enableScanlines = false
        
        // Disable distortion line
        settings.distortionLine.enabled = false
        settings.distortionLine.intenseEffectsHeight = 0
        settings.distortionLine.horizontalChromaticStrength = 0
        settings.distortionLine.contrastIntensity = 0
        
        // Disable border effects
        settings.borderChromaticStrength = 0
        settings.borderContrastIntensity = 0
        
        return settings
    }
    
    // MARK: - Scanlines
    /// Enable/disable CRT scanlines overlay
    var enableScanlines: Bool = true
}

// MARK: - Preview
#Preview {
    @Previewable @State var currentFloor = Constants.Floors.defaultFloor
    @Previewable @State var showIndex = false
    @Previewable @State var zoomScale: CGFloat = 1.0
    @Previewable @StateObject var motionManager = MotionManager()
<<<<<<< Updated upstream
    @Previewable @StateObject var animationCoordinator = AnimationCoordinator()
=======
>>>>>>> Stashed changes
    
    ZStack {
        Color.crtBackground
            .ignoresSafeArea()
        
        UIOverlayView(
            currentFloor: $currentFloor,
            showIndex: $showIndex,
            zoomScale: $zoomScale,
            motionManager: motionManager,
<<<<<<< Updated upstream
            animationCoordinator: animationCoordinator,
=======
>>>>>>> Stashed changes
            haptic: UIImpactFeedbackGenerator(style: .medium),
            onSelectLevelPressed: { showIndex.toggle() },
            onResetZoom: { zoomScale = 1.0 },
            crtSettings: .standard // Try .subtle, .intense, .minimal, or .none
        )
    }
    .preferredColorScheme(.dark)
}
