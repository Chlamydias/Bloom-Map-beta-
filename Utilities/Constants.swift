//
//  Constants.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/28/25.
//


//
//  Constants.swift
//  Bloom Map
//
//  Centralized constants for the application
//

import SwiftUI

// MARK: - App Constants
enum Constants {
    
    // MARK: - Layout
    enum Layout {
        static let mapWidth: CGFloat = 7200
        static let mapHeight: CGFloat = 5200
        static let floorPlanWidth: CGFloat = 6867
        static let floorPlanHeight: CGFloat = 4889
        static let bottomBarHeight: CGFloat = 120
        static let standardPadding: CGFloat = 20
        static let componentPadding: CGFloat = 22
        static let componentSpacing: CGFloat = 22
        static let dividerHeight: CGFloat = 1
    }
    
    // MARK: - Initial Map Position
    enum MapPosition {
        static let initialCenterX: CGFloat = 2250
        static let initialCenterY: CGFloat = 2750
    }
    
    // MARK: - Zoom Settings
    enum Zoom {
        static let minimum: CGFloat = 0.25
        static let maximum: CGFloat = 5.0
        static let `default`: CGFloat = 1.0
    }
    
    // MARK: - Animation Durations
    enum Animation {
        static let standard: Double = 0.3
        static let fast: Double = 0.1
        static let loading: Double = 0.5
        static let loadingDelay: Double = 1.5
    }
    
    // MARK: - Parallax Settings
    enum Parallax {
        static let maintenanceRollMultiplier: Double = 24
        static let maintenancePitchMultiplier: Double = 24
        static let maintenanceOffsetScale: Double = 0.06
        static let maintenanceZoomScale: Double = 0.06
        
        static let labsRollMultiplier: Double = 36
        static let labsPitchMultiplier: Double = 36
        static let labsOffsetScale: Double = 0.04
        static let labsZoomScale: Double = 0.03
        
        static let surfaceAccessRollMultiplier: Double = 48
        static let surfaceAccessPitchMultiplier: Double = 48
        static let surfaceAccessOffsetScale: Double = 0.02
        static let surfaceAccessZoomScale: Double = 0.02
        
        static let surfaceRollMultiplier: Double = 60
        static let surfacePitchMultiplier: Double = 60
        static let surfaceOffsetScale: Double = 0.01
        static let surfaceZoomScale: Double = 0.04
        
        static let adjacentFloorOpacity: Double = 0.1
        static let adjacentFloorBlur: CGFloat = 2
    }
    
    // MARK: - CRT Effects
    enum CRTEffects {
        static let scanlineHeight: CGFloat = 3
        static let scanlineOpacity: Double = 0.25
        static let vignetteInnerRadius: CGFloat = 0.3
        static let vignetteOuterRadius: CGFloat = 0.7
        static let vignetteMaxOpacity: Double = 0.3
        static let noiseOpacity: Double = 0.02
        
        // Chromatic Aberration
        static let chromaticAberrationStrength: Float = 0.5
        static let chromaticAberrationGyroMultiplier: Double = 2.0
        
        // Distortion Line
        static let distortionSpeed: Double = 5.0
        static let distortionHeight: CGFloat = 50
        static let distortionIntensity: CGFloat = 100
        static let staticTrailHeight: CGFloat = 100
        static let staticIntensity: Double = 1.2
        static let staticDensity: Double = 1.0
        static let horizontalChromaticStrength: Float = 50.0
        static let chromaticOffsetX: CGFloat = 2.5
        static let chromaticOffsetY: CGFloat = 1.5
        static let blurRadius: CGFloat = 15.0
        static let blurHeight: CGFloat = 250
        static let intenseEffectsHeight: CGFloat = 120
        static let contrastIntensity: Float = 3.0
    }
    
    // MARK: - Typography
    enum Typography {
        static let titleSize: CGFloat = 22
        static let subtitleSize: CGFloat = 20
        static let bodySize: CGFloat = 16
        static let captionSize: CGFloat = 14
        static let smallSize: CGFloat = 6
        
        static let heavyWeight: Font.Weight = .heavy
        static let boldWeight: Font.Weight = .bold
        
        static let titleKerning: CGFloat = 1.6
        static let subtitleKerning: CGFloat = 4.0
        static let bodyKerning: CGFloat = 2.2
        static let captionKerning: CGFloat = 1.32
    }
    
    // MARK: - UI Elements
    enum UI {
        static let buttonWidth: CGFloat = 148
        static let buttonHeight: CGFloat = 48
        static let borderWidth: CGFloat = 2
        static let iconSize: CGFloat = 20
        static let closeIconSize: CGFloat = 20
    }
    
    // MARK: - Typewriter Settings
    enum Typewriter {
        static let defaultSpeed: Double = 20
        static let fastSpeed: Double = 25
        static let veryFastSpeed: Double = 30
        static let cursorBlinkSpeed: Double = 0.5
        static let lineStaggerDelay: Double = 0.15
        static let transitionPoint: Double = 0.75
    }
    
    // MARK: - Loading Screen
    enum Loading {
        static let iconSize: CGFloat = 80
        static let textSize: CGFloat = 18
        static let textHeight: CGFloat = 30
        static let typewriterDelay: Double = 0.05
        static let messageDelay: Double = 0.3
        static let iconShadowRadius: CGFloat = 20
        static let textShadowRadius: CGFloat = 8
        static let iconShadowOpacity: Double = 0.8
        static let textShadowOpacity: Double = 0.6
    }
    
    // MARK: - Motion
    enum Motion {
        static let updateInterval: Double = 0.01
    }
    
    // MARK: - Asset Names
    enum Assets {
        enum FloorPlans {
            static let maintenance = "maintenance-floor-plan"
            static let labs = "labs-floor-plan"
            static let surfaceAccess = "surface-access-floor-plan"
            static let surface = "surface-floor-plan"
        }
        
        enum Icons {
            static let door = "door-icon"
            static let pressurizedDoor = "pressurized-door-icon"
            static let maintenanceHatch = "maintenance-hatch-icon"
            static let corridor = "corridor-icon"
        }
        
        enum System {
            static let display = "display"
            static let xmark = "xmark"
            static let arrowForward = "arrowtriangle.forward.fill"
        }
    }
    
    // MARK: - Floor Information
    enum Floors {
        static let surfaceNumber = 1
        static let surfaceAccessNumber = 2
        static let labsNumber = 3
        static let maintenanceNumber = 4
        
        static let defaultFloor = labsNumber
        
        enum Names {
            static let surface = "SURFACE"
            static let surfaceAccess = "SURFACE ACCESS"
            static let labs = "LABS"
            static let maintenance = "MAINTENANCE"
        }
        
        enum NamesJapanese {
            static let surface = "地表"
            static let surfaceAccess = "地表アクセス"
            static let labs = "研究所"
            static let maintenance = "整備"
        }
    }
}