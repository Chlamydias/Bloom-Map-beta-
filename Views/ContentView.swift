//
//  ContentView.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Content View
struct ContentView: View {
    @State private var currentFloor = 3  // Default to Labs level
    @State private var showIndex = false
    @State private var zoomScale: CGFloat = 1.0
    @State private var contentOffset: CGPoint = .zero
    @State private var isLoading = true
    @State private var selectedRoom: Room?
    @State private var showRoomDetail = false
    @StateObject private var motionManager = MotionManager()
    private let haptic = UIImpactFeedbackGenerator(style: .medium)
    
    // Initial center point on the map
    private let initialCenterX: CGFloat = 2250
    private let initialCenterY: CGFloat = 2750
    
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
        .onChange(of: currentFloor) { oldValue, newValue in
            // Close room detail when switching floors
            if showRoomDetail {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showRoomDetail = false
                }
                selectedRoom = nil
            }
        }
        .onAppear {
            // Simulate loading time
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeInOut(duration: 0.5)) {
                    isLoading = false
                }
            }
        }
    }
    
    var mainContent: some View {
        ZStack {
            // Background fills entire screen
            Color.crtBackground
                .ignoresSafeArea()
            
            // MAP VIEW - BOTTOM LAYER (all floors with parallax depth)
            VStack(spacing: 0) {
                Spacer()
                    .frame(height: 0)
                
                ZoomableScrollView(
                    zoomScale: $zoomScale,
                    contentOffset: $contentOffset,
                    initialCenterX: initialCenterX,
                    initialCenterY: initialCenterY
                ) {
                    ZStack {
                        // MAINTENANCE (deepest layer - floor 4)
                        Image("maintenance-floor-plan")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 6867, height: 4889)
                            .opacity(currentFloor == 4 ? 1.0 : (currentFloor == 3 ? 0.1 : 0))
                            .blur(radius: currentFloor == 4 ? 0 : 2)
                            .offset(
                                x: motionManager.roll * 24 + (contentOffset.x * 0.06),
                                y: motionManager.pitch * 24 + (contentOffset.y * 0.06)
                            )
                            .scaleEffect(1.0 - (zoomScale - 1.0) * 0.06)
                        
                        // LABS (floor 3)
                        Image("labs-floor-plan")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 6867, height: 4889)
                            .opacity(currentFloor == 3 ? 1.0 : (currentFloor == 2 || currentFloor == 4 ? 0.1 : 0))
                            .blur(radius: currentFloor == 3 ? 0 : 2)
                            .offset(
                                x: motionManager.roll * 36 + (contentOffset.x * 0.04),
                                y: motionManager.pitch * 36 + (contentOffset.y * 0.04)
                            )
                            .scaleEffect(1.0 - (zoomScale - 1.0) * 0.03)
                        
                        // SURFACE ACCESS (floor 2)
                        Image("surface-access-floor-plan")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 6867, height: 4889)
                            .opacity(currentFloor == 2 ? 1.0 : (currentFloor == 1 ? 0.1 : 0))
                            .blur(radius: currentFloor == 2 ? 0 : 2)
                            .offset(
                                x: motionManager.roll * 48 + (contentOffset.x * 0.02),
                                y: motionManager.pitch * 48 + (contentOffset.y * 0.02)
                            )
                            .scaleEffect(1.0 + (zoomScale - 1.0) * 0.02)
                        
                        // SURFACE (closest layer - floor 1)
                        Image("surface-floor-plan")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 6867, height: 4889)
                            .opacity(currentFloor == 1 ? 1.0 : 0)
                            .blur(radius: currentFloor == 1 ? 0 : 2)
                            .offset(
                                x: motionManager.roll * 60 + (contentOffset.x * 0.01),
                                y: motionManager.pitch * 60 + (contentOffset.y * 0.01)
                            )
                            .scaleEffect(1.0 + (zoomScale - 1.0) * 0.04)
                    }
                    .frame(width: 7200, height: 5200)
                }
            }
            
            // BOTTOM BAR
            BottomBar(
                currentFloor: currentFloor,
                showIndex: showIndex,
                motionManager: motionManager,
                onNotesPressed: {
                    // Add notes functionality here
                },
                onSelectLevelPressed: {
                    showIndex.toggle()
                }
            )
            //.phosphorGlow(intensity: 1, brightness: 1)
            .chromaticAberration(strength: 0.5, pitch: motionManager.pitch, roll: motionManager.roll)
            .modifier(IntenseChromaticAberrationZone(
                speed: 5.0,
                height: 50,
                intenseEffectsHeight: 120,
                horizontalChromaticStrength: 10.0,
                contrastIntensity: 3.0
            ))
            
            // INDEX OVERLAY
            if showIndex {
                IndexView(
                    isPresented: $showIndex,
                    currentFloor: $currentFloor,
                    haptic: haptic
                )
                //.phosphorGlow(intensity: 0.25, brightness: 1.5)
                .chromaticAberration(strength: 0.5, pitch: motionManager.pitch, roll: motionManager.roll)
                .modifier(IntenseChromaticAberrationZone(
                    speed: 5.0,
                    height: 50,
                    intenseEffectsHeight: 120,
                    horizontalChromaticStrength: 5.0,
                    contrastIntensity: 1.5
                ))
            }
            
            // MAP KEY
            if !showIndex {
                VStack {
                    HStack {
                        MapKey()
                            //.phosphorGlow(intensity: 0.25, brightness: 2)
                            .chromaticAberration(strength: 2.5, pitch: motionManager.pitch, roll: motionManager.roll)
                            .modifier(IntenseChromaticAberrationZone(
                                speed: 5.0,
                                height: 50,
                                intenseEffectsHeight: 120,
                                horizontalChromaticStrength: 10.0,
                                contrastIntensity: 3.0
                            ))
                        Spacer()
                    }
                    Spacer()
                }
                .padding(.top, 0)
                .padding(.leading, 0)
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
            // Add ONLY the visual overlay effects - don't duplicate/blur the entire content
            CRTDistortionLineOverlay(
                speed: 5.0,
                height: 50,
                intensity: 100,
                staticTrailHeight: 100,
                staticIntensity: 1.2,
                staticDensity: 1,
                chromaticAberrationEnabled: true,
                chromaticStrength: 50,  // Increased for more intense effect
                chromaticOffset: CGPoint(x: 2.5, y: 1.5),  // Increased offset for more pronounced split
                blurRadius: 15.0,
                blurHeight: 250
            )
        }
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .previewDevice("iPad Pro (12.9-inch) (6th generation)")
            .preferredColorScheme(.dark)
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
                    let lineHeight: CGFloat = 3
                    let lineCount = Int(size.height / lineHeight) + 1
                    
                    for i in 0..<lineCount {
                        let y = CGFloat(i) * lineHeight + animationOffset
                        if y >= 0 && y <= size.height {
                            var path = Path()
                            path.move(to: CGPoint(x: 0, y: y))
                            path.addLine(to: CGPoint(x: size.width, y: y))
                            
                            context.stroke(
                                path,
                                with: .color(.black.opacity(0.25)),
                                lineWidth: 1
                            )
                        }
                    }
                }
                
                // Vignette
                RadialGradient(
                    gradient: Gradient(colors: [
                        .clear,
                        .black.opacity(0.3)
                    ]),
                    center: .center,
                    startRadius: geometry.size.width * 0.3,
                    endRadius: geometry.size.width * 0.7
                )
                
                // Subtle noise overlay
                Rectangle()
                    .fill(.black.opacity(0.02))
                    .blendMode(.overlay)
            }
            .allowsHitTesting(false)
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.linear(duration: 2).repeatForever(autoreverses: false)) {
                animationOffset = 3
            }
        }
    }
}

// MARK: - Intense Chromatic Aberration Zone
/// ViewModifier that creates an intense chromatic aberration zone that follows the scan line
/// This applies effects to already-rendered content without duplicating large textures
struct IntenseChromaticAberrationZone: ViewModifier {
    let speed: Double
    let height: CGFloat
    let intenseEffectsHeight: CGFloat
    let horizontalChromaticStrength: Float
    let contrastIntensity: Float
    
    func body(content: Content) -> some View {
        GeometryReader { geometry in
            ZStack {
                // Original content
                content
                
                // Intense effects layer that follows the scan line
                TimelineView(.animation) { timeline in
                    let progress = (timeline.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: speed) / speed)
                    let startY: CGFloat = -height
                    let endY: CGFloat = geometry.size.height + height
                    let currentY = startY + (CGFloat(progress) * (endY - startY))
                    
                    content
                        .horizontalChromaticAberration(strength: horizontalChromaticStrength)
                        .extremeContrast(intensity: contrastIntensity)
                        .mask(
                            Rectangle()
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            .clear,                     // Far from line: no effect
                                            .black.opacity(0.3),        // Starting to appear
                                            .black.opacity(0.7),        // Getting stronger
                                            .black.opacity(1.0),        // Near line: extreme effect
                                            .black.opacity(1.0)         // At line: extreme effect
                                        ],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(width: geometry.size.width, height: intenseEffectsHeight)
                                .position(x: geometry.size.width / 2, y: currentY - (intenseEffectsHeight / 2))
                        )
                        .allowsHitTesting(false)
                }
            }
        }
    }
}
