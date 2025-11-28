//
//  ScanlineAnimationManager.swift
//  Bloom Map
//
//  Manages synchronized scanline animation across UI and map
//

import SwiftUI
import Combine

/// Manages the synchronized scanline animation progress
class ScanlineAnimationManager: ObservableObject {
    @Published var animationProgress: Double = 0.0
    
    private var cancellable: AnyCancellable?
    
    init() {
        startAnimation()
    }
    
    private func startAnimation() {
        // Update at 60fps for smooth animation
        cancellable = Timer.publish(every: 1.0/60.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                
                let currentTime = Date().timeIntervalSinceReferenceDate
                self.animationProgress = currentTime.truncatingRemainder(dividingBy: Constants.CRTEffects.distortionSpeed) / Constants.CRTEffects.distortionSpeed
            }
    }
    
    deinit {
        cancellable?.cancel()
    }
}
