//
//  ContentView.swift
//  Bloom Map
//
//  Main view coordinating the interactive map interface
//

import SwiftUI

// MARK: - Content View
struct ContentView: View {
    @State private var currentFloor = Constants.Floors.defaultFloor
    @State private var showIndex = false
    @State private var zoomScale: CGFloat = Constants.Zoom.default
    @State private var contentOffset: CGPoint = .zero
    @State private var isLoading = true
    @State private var selectedRoom: Room?
    @State private var showRoomDetail = false
    @StateObject private var motionManager = MotionManager()
    
    // Map key customization
    @State private var mapKeyStrokeWidth: CGFloat = 4
    @State private var mapKeyHorizontalOffset: CGFloat = 16
    @State private var mapKeyVerticalOffset: CGFloat = 16
    
    // Zoom debug view customization
    @State private var zoomDebugStrokeWidth: CGFloat = 4
    @State private var zoomDebugHorizontalOffset: CGFloat = 18
    @State private var zoomDebugVerticalOffset: CGFloat = 16.5
    
    // Main border customization
    @State private var mainBorderWidth: CGFloat = 4
    @State private var mainBorderCornerRadius: CGFloat = 30  // iPad physical corner radius
    
    // Bottom bar customization
    @State private var bottomBarStrokeWidth: CGFloat = 4
    @State private var bottomBarVerticalOffset: CGFloat = 0
    
    // CRT effect settings - adjust these to change all UI overlay effects at once
    @State private var crtSettings = CRTEffectSettings.intense // Try .standard, .intense, .minimal, or .none
    
    private let haptic = UIImpactFeedbackGenerator(style: .medium)
    
    var body: some View {
        ZStack {
            if isLoading {
                LoadingView()
                    .transition(.opacity)
            } else {
                mainContent
                    .transition(.opacity)
            }
        }
        .onChange(of: currentFloor) { _, _ in
            handleFloorChange()
        }
        .onChange(of: zoomScale) { _, newValue in
            // Print zoom level for testing
            print("🔍 Zoom Level: \(String(format: "%.2f", newValue))x")
        }
        .onAppear {
            simulateLoading()
        }
    }
    
    // MARK: - Main Content
    
    private var mainContent: some View {
        ZStack {
            // Background
            Color.crtBackground
                .ignoresSafeArea()
            
            // Map container with all floor layers
            MapContainerView(
                currentFloor: $currentFloor,
                zoomScale: $zoomScale,
                contentOffset: $contentOffset,
                motionManager: motionManager
            )
            
            // UI overlay with all interface elements
            UIOverlayView(
                currentFloor: $currentFloor,
                showIndex: $showIndex,
                zoomScale: $zoomScale,
                motionManager: motionManager,
                haptic: haptic,
                onSelectLevelPressed: toggleIndex,
                onResetZoom: resetZoom,
                mapKeyStrokeWidth: mapKeyStrokeWidth,
                mapKeyHorizontalOffset: mapKeyHorizontalOffset,
                mapKeyVerticalOffset: mapKeyVerticalOffset,
                zoomDebugStrokeWidth: zoomDebugStrokeWidth,
                zoomDebugHorizontalOffset: zoomDebugHorizontalOffset,
                zoomDebugVerticalOffset: zoomDebugVerticalOffset,
                mainBorderWidth: mainBorderWidth,
                mainBorderCornerRadius: mainBorderCornerRadius,
                bottomBarStrokeWidth: bottomBarStrokeWidth,
                bottomBarVerticalOffset: bottomBarVerticalOffset,
                crtSettings: crtSettings
            )
        }
        .ignoresSafeArea()
        .background(Color.crtBackground.ignoresSafeArea())
        .preferredColorScheme(.dark)
        .statusBarHidden(true)
        .persistentSystemOverlays(.hidden)
    }
    
    // MARK: - Actions
    
    /// Handles floor change events
    private func handleFloorChange() {
        if showRoomDetail {
            withAnimation(.easeInOut(duration: Constants.Animation.standard)) {
                showRoomDetail = false
            }
            selectedRoom = nil
        }
    }
    
    /// Toggles the floor index overlay
    private func toggleIndex() {
        showIndex.toggle()
    }
    
    /// Resets zoom to 100% (1.0x)
    private func resetZoom() {
        withAnimation(.easeInOut(duration: Constants.Animation.standard)) {
            zoomScale = 1.0
        }
        haptic.impactOccurred()
    }
    
    /// Simulates loading delay
    private func simulateLoading() {
        DispatchQueue.main.asyncAfter(deadline: .now() + Constants.Animation.loadingDelay) {
            withAnimation(.easeInOut(duration: Constants.Animation.loading)) {
                isLoading = false
            }
        }
    }
}

// MARK: - Zoom Debug View
struct ZoomDebugView: View {
    // MARK: - Required Properties
    let zoomScale: CGFloat
    
    // MARK: - Configurable Properties
    
    /// The width of the stroke border around the debug view
    var strokeWidth: CGFloat = 1
    
    /// Horizontal offset from the trailing edge (negative values move left, positive moves right)
    var horizontalOffset: CGFloat = 0
    
    /// Vertical offset from the top edge (negative values move up, positive moves down)
    var verticalOffset: CGFloat = 0
    
    // MARK: - Private Properties
    
    @State private var detectedCornerRadius: CGFloat?
    
    /// Get the actual display corner radius from the device screen
    private var displayCornerRadius: CGFloat {
        // Use detected corner radius if available, otherwise fallback to default
        if let detected = detectedCornerRadius {
            return detected
        }
        
        // Try to get corner radius from the key window
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            // Access the private _cornerRadius property via KVC
            if let radius = window.value(forKey: "_" + "cornerRadius") as? CGFloat, radius > 0 {
                return radius
            }
        }
        
        // Fallback to typical iPad display corner radius
        return 39
    }
    
    /// Calculate the effective corner radius based on offset from the screen edge
    /// As the view moves away from the corner, the radius should decrease to maintain
    /// the appearance of following the viewport's contour
    private var effectiveCornerRadius: CGFloat {
        // Calculate the distance from the corner (using Pythagorean theorem for diagonal offset)
        let offsetDistance = sqrt(pow(horizontalOffset, 2) + pow(verticalOffset, 2))
        
        // Decrease corner radius proportionally to the offset
        // The radius decreases as we move away from the corner to maintain contour
        let adjustedRadius = max(0, displayCornerRadius - offsetDistance)
        
        return adjustedRadius
    }
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            Text("ZOOM")
                .smallStyle()
                .foregroundColor(Color.white.opacity(Constants.Typography.Opacity.low))
            
            Text(String(format: "%.2fx", zoomScale))
                .bodyStyle()
                .foregroundColor(Color.white)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.dark.opacity(1))
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: 0,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: effectiveCornerRadius
            )
        )
        .overlay(
            UnevenRoundedRectangle(
                topLeadingRadius: 0,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: effectiveCornerRadius
            )
            .stroke(Color.main.opacity(1), lineWidth: strokeWidth)
        )
        .offset(x: -horizontalOffset, y: verticalOffset)
    }
}

// MARK: - CRT Scanlines Overlay
struct CRTScanlinesOverlay: View {
    @State private var animationOffset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Scanlines
                Canvas { context, size in
                    let lineCount = Int(size.height / Constants.CRTEffects.scanlineHeight) + 1
                    
                    for i in 0..<lineCount {
                        let y = CGFloat(i) * Constants.CRTEffects.scanlineHeight + animationOffset
                        if y >= 0 && y <= size.height {
                            var path = Path()
                            path.move(to: CGPoint(x: 0, y: y))
                            path.addLine(to: CGPoint(x: size.width, y: y))
                            
                            context.stroke(
                                path,
                                with: .color(.black.opacity(Constants.CRTEffects.scanlineOpacity)),
                                lineWidth: 1
                            )
                        }
                    }
                }
                
                // Vignette
                RadialGradient(
                    gradient: Gradient(colors: [
                        .clear,
                        .black.opacity(Constants.CRTEffects.vignetteMaxOpacity)
                    ]),
                    center: .center,
                    startRadius: geometry.size.width * Constants.CRTEffects.vignetteInnerRadius,
                    endRadius: geometry.size.width * Constants.CRTEffects.vignetteOuterRadius
                )
                
                // Subtle noise overlay
                Rectangle()
                    .fill(.black.opacity(Constants.CRTEffects.noiseOpacity))
                    .blendMode(.overlay)
            }
            .allowsHitTesting(false)
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(
                .linear(duration: 2)
                .repeatForever(autoreverses: false)
            ) {
                animationOffset = Constants.CRTEffects.scanlineHeight
            }
        }
    }
}

// MARK: - Intense Chromatic Aberration Modifier
/// ViewModifier that creates an intense chromatic aberration zone that follows the scan line
struct IntenseChromaticAberrationModifier: ViewModifier {
    let motionManager: MotionManager
    var reducedIntensity: Bool = false
    
    func body(content: Content) -> some View {
        GeometryReader { geometry in
            ZStack {
                // Original content
                content
                
                // Intense effects layer that follows the scan line
                TimelineView(.animation) { timeline in
                    let progress = (timeline.date.timeIntervalSinceReferenceDate
                        .truncatingRemainder(dividingBy: Constants.CRTEffects.distortionSpeed)
                        / Constants.CRTEffects.distortionSpeed)
                    let startY: CGFloat = -Constants.CRTEffects.distortionHeight
                    let endY: CGFloat = geometry.size.height + Constants.CRTEffects.distortionHeight
                    let currentY = startY + (CGFloat(progress) * (endY - startY))
                    
                    let chromaticStrength = reducedIntensity
                        ? Constants.CRTEffects.horizontalChromaticStrength * 0.5
                        : Constants.CRTEffects.horizontalChromaticStrength
                    
                    let contrastIntensity = reducedIntensity
                        ? Constants.CRTEffects.contrastIntensity * 0.5
                        : Constants.CRTEffects.contrastIntensity
                    
                    content
                        .horizontalChromaticAberration(strength: Float(chromaticStrength))
                        .extremeContrast(intensity: Float(contrastIntensity))
                        .mask(
                            Rectangle()
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            .clear,
                                            .black.opacity(0.3),
                                            .black.opacity(0.7),
                                            .black.opacity(1.0),
                                            .black.opacity(1.0)
                                        ],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(
                                    width: geometry.size.width,
                                    height: Constants.CRTEffects.intenseEffectsHeight
                                )
                                .position(
                                    x: geometry.size.width / 2,
                                    y: currentY - (Constants.CRTEffects.intenseEffectsHeight / 2)
                                )
                        )
                        .allowsHitTesting(false)
                }
            }
        }
    }
}

// MARK: - Tight Intense Chromatic Aberration Modifier
/// ViewModifier with customizable chromatic aberration strength for the scan line effect
struct TightIntenseChromaticAberrationModifier: ViewModifier {
    let motionManager: MotionManager
    var chromaticStrength: Float = 2.0
    var contrastIntensity: Float = 1.0
    
    func body(content: Content) -> some View {
        GeometryReader { geometry in
            ZStack {
                // Original content
                content
                
                // Intense effects layer that follows the scan line
                TimelineView(.animation) { timeline in
                    let progress = (timeline.date.timeIntervalSinceReferenceDate
                        .truncatingRemainder(dividingBy: Constants.CRTEffects.distortionSpeed)
                        / Constants.CRTEffects.distortionSpeed)
                    let startY: CGFloat = -Constants.CRTEffects.distortionHeight
                    let endY: CGFloat = geometry.size.height + Constants.CRTEffects.distortionHeight
                    let currentY = startY + (CGFloat(progress) * (endY - startY))
                    
                    content
                        .horizontalChromaticAberration(strength: chromaticStrength)
                        .extremeContrast(intensity: contrastIntensity)
                        .mask(
                            Rectangle()
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            .clear,
                                            .black.opacity(0.3),
                                            .black.opacity(0.7),
                                            .black.opacity(1.0),
                                            .black.opacity(1.0)
                                        ],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(
                                    width: geometry.size.width,
                                    height: Constants.CRTEffects.intenseEffectsHeight
                                )
                                .position(
                                    x: geometry.size.width / 2,
                                    y: currentY - (Constants.CRTEffects.intenseEffectsHeight / 2)
                                )
                        )
                        .allowsHitTesting(false)
                }
            }
        }
    }
}

// MARK: - Preview
#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}
