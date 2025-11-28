//
//  AnimationCoordinator.swift
//  Bloom Map
//
//  Centralized animation timing coordinator to avoid multiple TimelineViews
//  calculating the same time-based values independently.
//

import SwiftUI
import Combine

// MARK: - Animation Coordinator
/// Provides synchronized animation timing for all CRT effects.
/// Instead of multiple TimelineViews, components observe this single source.
@MainActor
final class AnimationCoordinator: ObservableObject {

    // MARK: - Published Animation Values

    /// Scanline animation offset (0 to scanlineHeight, loops)
    @Published private(set) var scanlineOffset: CGFloat = 0

    /// Distortion line Y position (top to bottom of screen)
    @Published private(set) var distortionY: CGFloat = 0

    /// Normalized progress through distortion cycle (0.0 to 1.0)
    @Published private(set) var distortionProgress: Double = 0

    /// Current time for noise/shader effects
    @Published private(set) var effectTime: Float = 0

    // MARK: - Configuration

    private let distortionSpeed: Double
    private let distortionHeight: CGFloat
    private let scanlineHeight: CGFloat

    // MARK: - Private State

    private var displayLink: CADisplayLink?
    private var startTime: CFTimeInterval = 0
    private var screenHeight: CGFloat = UIScreen.main.bounds.height

    // MARK: - Initialization

    init(
        distortionSpeed: Double? = nil,
        distortionHeight: CGFloat? = nil,
        scanlineHeight: CGFloat? = nil
    ) {
        self.distortionSpeed = distortionSpeed ?? Constants.CRTEffects.distortionSpeed
        self.distortionHeight = distortionHeight ?? Constants.CRTEffects.distortionHeight
        self.scanlineHeight = scanlineHeight ?? Constants.CRTEffects.scanlineHeight

        startDisplayLink()
    }

    deinit {
        displayLink?.invalidate()
    }

    // MARK: - Public Methods

    /// Update screen height when geometry changes
    func updateScreenHeight(_ height: CGFloat) {
        screenHeight = height
    }

    /// Calculate distortion Y for a specific screen height (for GeometryReader contexts)
    func distortionY(for height: CGFloat) -> CGFloat {
        let startY: CGFloat = -distortionHeight
        let endY: CGFloat = height + distortionHeight
        return startY + (CGFloat(distortionProgress) * (endY - startY))
    }

    // MARK: - Private Methods

    private func startDisplayLink() {
        startTime = CACurrentMediaTime()

        displayLink = CADisplayLink(target: self, selector: #selector(handleDisplayLink))
        displayLink?.preferredFrameRateRange = CAFrameRateRange(minimum: 30, maximum: 60, preferred: 60)
        displayLink?.add(to: .main, forMode: .common)
    }

    @objc private func handleDisplayLink(_ link: CADisplayLink) {
        let elapsed = link.timestamp - startTime

        // Calculate all time-based values once per frame

        // 1. Distortion progress (0.0 to 1.0 over distortionSpeed seconds)
        distortionProgress = elapsed.truncatingRemainder(dividingBy: distortionSpeed) / distortionSpeed

        // 2. Distortion Y position
        let startY: CGFloat = -distortionHeight
        let endY: CGFloat = screenHeight + distortionHeight
        distortionY = startY + (CGFloat(distortionProgress) * (endY - startY))

        // 3. Scanline offset (loops every scanlineHeight pixels over 2 seconds)
        let scanlineProgress = elapsed.truncatingRemainder(dividingBy: 2.0) / 2.0
        scanlineOffset = scanlineHeight * CGFloat(scanlineProgress)

        // 4. Effect time for shaders (continuous)
        effectTime = Float(elapsed)
    }
}

// MARK: - Environment Key
private struct AnimationCoordinatorKey: EnvironmentKey {
    static let defaultValue: AnimationCoordinator? = nil
}

extension EnvironmentValues {
    var animationCoordinator: AnimationCoordinator? {
        get { self[AnimationCoordinatorKey.self] }
        set { self[AnimationCoordinatorKey.self] = newValue }
    }
}

// MARK: - View Extension
extension View {
    /// Injects the animation coordinator into the environment
    func withAnimationCoordinator(_ coordinator: AnimationCoordinator) -> some View {
        environment(\.animationCoordinator, coordinator)
    }
}
