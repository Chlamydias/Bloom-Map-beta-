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
        
        motionManager.deviceMotionUpdateInterval = 0.01 // Constants.Motion.updateInterval
        motionManager.startDeviceMotionUpdates(to: .main) { [weak self] data, error in
            guard let self = self, let data = data, error == nil else { return }
            
            Task { @MainActor in
                self.pitch = data.attitude.pitch
                self.roll = data.attitude.roll
            }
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
        stopMotionUpdates()
    }
}
