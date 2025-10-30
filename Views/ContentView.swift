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
            
            // Map layers
            mapView
            
            // Bottom navigation bar
            BottomBar(
                currentFloor: currentFloor,
                showIndex: showIndex,
                motionManager: motionManager,
                onNotesPressed: handleNotesPressed,
                onSelectLevelPressed: toggleIndex
            )
            .chromaticAberration(
                strength: Constants.CRTEffects.chromaticAberrationStrength,
                pitch: motionManager.pitch,
                roll: motionManager.roll
            )
            .modifier(
                IntenseChromaticAberrationModifier(
                    motionManager: motionManager
                )
            )
            
            // Index overlay
            if showIndex {
                IndexView(
                    isPresented: $showIndex,
                    currentFloor: $currentFloor,
                    haptic: haptic
                )
                .chromaticAberration(
                    strength: Constants.CRTEffects.chromaticAberrationStrength,
                    pitch: motionManager.pitch,
                    roll: motionManager.roll
                )
                .modifier(
                    IntenseChromaticAberrationModifier(
                        motionManager: motionManager,
                        reducedIntensity: true
                    )
                )
            }
            
            // Map key and zoom debug
            if !showIndex {
                VStack {
                    HStack {
                        MapKey()
                            .chromaticAberration(
                                strength: 2.5,
                                pitch: motionManager.pitch,
                                roll: motionManager.roll
                            )
                            .modifier(
                                IntenseChromaticAberrationModifier(
                                    motionManager: motionManager
                                )
                            )
                        Spacer()
                        
                        // Zoom level debug display
                        ZoomDebugView(zoomScale: zoomScale)
                    }
                    Spacer()
                }
                .padding(.top, 0)
                .padding(.leading, 0)
                .padding(.trailing, 20)
            }
        }
        .ignoresSafeArea()
        .background(Color.crtBackground.ignoresSafeArea())
        .preferredColorScheme(.dark)
        .statusBarHidden(true)
        .persistentSystemOverlays(.hidden)
        .overlay {
            CRTScanlinesOverlay()
        }
        .overlay {
            CRTDistortionLineOverlay(
                speed: Constants.CRTEffects.distortionSpeed,
                height: Constants.CRTEffects.distortionHeight,
                intensity: Constants.CRTEffects.distortionIntensity,
                staticTrailHeight: Constants.CRTEffects.staticTrailHeight,
                staticIntensity: Constants.CRTEffects.staticIntensity,
                staticDensity: Constants.CRTEffects.staticDensity,
                chromaticAberrationEnabled: true,
                chromaticStrength: Constants.CRTEffects.horizontalChromaticStrength,
                chromaticOffset: CGPoint(
                    x: Constants.CRTEffects.chromaticOffsetX,
                    y: Constants.CRTEffects.chromaticOffsetY
                ),
                blurRadius: Constants.CRTEffects.blurRadius,
                blurHeight: Constants.CRTEffects.blurHeight
            )
        }
    }
    
    // MARK: - Map View
    
    private var mapView: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: 0)
            
            ZoomableScrollView(
                zoomScale: $zoomScale,
                contentOffset: $contentOffset,
                initialCenterX: Constants.MapPosition.initialCenterX,
                initialCenterY: Constants.MapPosition.initialCenterY
            ) {
                ZStack {
                    // Render all floor layers with parallax
                    ForEach([
                        Constants.Floors.maintenanceNumber,
                        Constants.Floors.labsNumber,
                        Constants.Floors.surfaceAccessNumber,
                        Constants.Floors.surfaceNumber
                    ], id: \.self) { floorNumber in
                        FloorLayerView(
                            floorNumber: floorNumber,
                            currentFloor: currentFloor,
                            motionManager: motionManager,
                            contentOffset: contentOffset,
                            zoomScale: zoomScale
                        )
                    }
                }
                .frame(
                    width: Constants.Layout.mapWidth,
                    height: Constants.Layout.mapHeight
                )
            }
        }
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
    
    /// Handles notes button press
    private func handleNotesPressed() {
        // TODO: Implement notes functionality
        print("Notes button pressed")
    }
    
    /// Toggles the floor index overlay
    private func toggleIndex() {
        showIndex.toggle()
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
    let zoomScale: CGFloat
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 4) {
            Text("ZOOM")
                .smallStyle()
                .foregroundColor(Color.coralRed.opacity(Constants.Typography.Opacity.low))
            
            Text(String(format: "%.2fx", zoomScale))
                .bodyStyle()
                .foregroundColor(Color.coralRed)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color.crtBackground.opacity(0.8))
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(Color.coralRed.opacity(0.3), lineWidth: 1)
        )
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

// MARK: - Preview
#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}
