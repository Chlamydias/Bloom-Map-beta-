//
//  MotionManager.swift
//  Bloom Map
//
//  Manages device motion updates for parallax effects
//

import SwiftUI
import CoreMotion
import Combine

// MARK: - Motion Manager
@MainActor
class MotionManager: ObservableObject {
    private let motionManager = CMMotionManager()
    
    @Published var pitch: Double = 0.0
    @Published var roll: Double = 0.0
    
    private var isActive = false
    
    init() {
        startMotionUpdates()
    }
    
    /// Starts listening to device motion updates
    func startMotionUpdates() {
        guard !isActive, motionManager.isDeviceMotionAvailable else { return }
        
        motionManager.deviceMotionUpdateInterval = Constants.Motion.updateInterval
        motionManager.startDeviceMotionUpdates(to: .main) { [weak self] data, error in
            guard let self = self, let data = data, error == nil else { return }
            
            // Update directly - we're already on main thread via .main queue
            self.pitch = data.attitude.pitch
            self.roll = data.attitude.roll
        }
        
        isActive = true
    }
    
    /// Stops listening to device motion updates
    func stopMotionUpdates() {
        guard isActive else { return }
        motionManager.stopDeviceMotionUpdates()
        isActive = false
    }
    
    deinit {
        // CMMotionManager's stopDeviceMotionUpdates is thread-safe
        // We can call it directly without going through the main actor
        motionManager.stopDeviceMotionUpdates()
    }
}
