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
    
    // MARK: - Map Offsets
    /// Base offsets for each floor map to control overlap positioning
    enum MapOffsets {
        static let maintenanceOffset: CGSize = CGSize(width: 175, height: 550)
        static let labsOffset: CGSize = CGSize(width: 500, height: 500)
        static let surfaceAccessOffset: CGSize = CGSize(width: 2100, height: 1150)
        static let surfaceOffset: CGSize = CGSize(width: 2450, height: -200)
    }
    
    // MARK: - Parallax Settings
    enum Parallax {
        static let adjacentFloorOpacity: Double = 0.1
        static let adjacentFloorBlur: CGFloat = 2

        /// Consolidated parallax configuration for each floor
        struct Config {
            let rollMultiplier: Double
            let pitchMultiplier: Double
            let offsetScale: Double
            let zoomScale: Double  // Positive = zoom in increases scale, negative = decreases
        }

        /// Get parallax config for a floor number (single lookup instead of 4 switch statements)
        static func config(for floorNumber: Int) -> Config {
            switch floorNumber {
            case Floors.maintenanceNumber:
                return Config(
                    rollMultiplier: 24,
                    pitchMultiplier: 24,
                    offsetScale: 0.06,
                    zoomScale: -0.06
                )
            case Floors.labsNumber:
                return Config(
                    rollMultiplier: 36,
                    pitchMultiplier: 36,
                    offsetScale: 0.04,
                    zoomScale: -0.03
                )
            case Floors.surfaceAccessNumber:
                return Config(
                    rollMultiplier: 48,
                    pitchMultiplier: 48,
                    offsetScale: 0.02,
                    zoomScale: 0.02
                )
            case Floors.surfaceNumber:
                return Config(
                    rollMultiplier: 60,
                    pitchMultiplier: 60,
                    offsetScale: 0.01,
                    zoomScale: 0.04
                )
            default:
                return Config(
                    rollMultiplier: 0,
                    pitchMultiplier: 0,
                    offsetScale: 0,
                    zoomScale: 0
                )
            }
        }

        // Legacy accessors for backwards compatibility (can be removed later)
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
<<<<<<< Updated upstream
=======
        
        static let adjacentFloorOpacity: Double = 0.2
        static let adjacentFloorBlur: CGFloat = 2
>>>>>>> Stashed changes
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
        static let chromaticAberrationStrength: Float = 1.5
        static let mapKeyChromaticAberrationStrength: Float = 1.5
        static let chromaticAberrationGyroMultiplier: Double = 1.5
        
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
        // Font Sizes
        static let heroSize: CGFloat = 28
        static let titleSize: CGFloat = 18
        static let subtitleSize: CGFloat = 20
        static let bodySize: CGFloat = 16
        static let bodyLargeSize: CGFloat = 18
        static let captionSize: CGFloat = 14
        static let smallSize: CGFloat = 10
        static let tinySize: CGFloat = 6
        
        // Font Weights
        static let heavyWeight: Font.Weight = .heavy
        static let boldWeight: Font.Weight = .bold
        static let regularWeight: Font.Weight = .regular
        
        // Kerning (Letter Spacing)
        static let titleKerning: CGFloat = 1.6
        static let subtitleKerning: CGFloat = 4.0
        static let bodyKerning: CGFloat = 2.2
        static let captionKerning: CGFloat = 1.32
        
        // MARK: - Text Styles
        
        // Hero Text (Room Detail Titles)
        struct Hero {
            static let size: CGFloat = heroSize
            static let weight: Font.Weight = boldWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = 0
        }
        
        // Title Text (Bottom Bar, Floor Names)
        struct Title {
            static let size: CGFloat = titleSize
            static let weight: Font.Weight = heavyWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = titleKerning
        }
        
        // Subtitle Text (Level Cards)
        struct Subtitle {
            static let size: CGFloat = subtitleSize
            static let weight: Font.Weight = heavyWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = subtitleKerning
        }
        
        // Body Text (Buttons, Room Descriptions)
        struct Body {
            static let size: CGFloat = bodySize
            static let weight: Font.Weight = boldWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = bodyKerning
        }
        
        // Body Large Text (Room Detail Descriptions)
        struct BodyLarge {
            static let size: CGFloat = bodyLargeSize
            static let weight: Font.Weight = regularWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = 0
        }
        
        // Caption Text (Map Key, Level Card Rooms, Loading Text)
        struct Caption {
            static let size: CGFloat = captionSize
            static let weight: Font.Weight = heavyWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = captionKerning
        }
        
        // Caption Regular (Room Detail Features)
        struct CaptionRegular {
            static let size: CGFloat = captionSize
            static let weight: Font.Weight = regularWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = 0
        }
        
        // Small Text (Zoom Debug Label)
        struct Small {
            static let size: CGFloat = smallSize
            static let weight: Font.Weight = boldWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = 0
        }
        
        // Tiny Text (Icons, Arrows)
        struct Tiny {
            static let size: CGFloat = tinySize
            static let weight: Font.Weight = regularWeight
            static let design: Font.Design = .monospaced
            static let kerning: CGFloat = 0
        }
        
        // MARK: - Color Opacity Presets
        enum Opacity {
            static let full: Double = 1.0
            static let high: Double = 0.9
            static let medium: Double = 0.8
            static let low: Double = 0.6
            static let veryLow: Double = 0.4
        }
    }
    
    // MARK: - Map Styling
    enum MapStyling {
        // Room Text
        static let roomTextSize: CGFloat = 6
        static let roomTextWeight: Font.Weight = .bold
        static let roomTextTracking: CGFloat = 2.4
        static let roomTextPaddingHorizontal: CGFloat = 8
        static let roomTextPaddingVertical: CGFloat = 4
        
        // Room Text Zoom Thresholds
        static let roomTextHideZoom: CGFloat = 0.30      // Below this: hidden
        static let roomTextMinZoom: CGFloat = 0.45       // At this zoom: 10pt (minimum)
        static let roomTextMinSize: CGFloat = 10         // Minimum text size (never smaller)
        static let roomTextMaxZoom: CGFloat = 1.0        // At 100%+: 18pt
        static let roomTextMaxSize: CGFloat = 18         // Maximum text size at 100%
        
        // Overline Text (smaller than room text, different thresholds)
        static let overlineTextHideZoom: CGFloat = 0.40  // Below this: hidden
        static let overlineTextMinSize: CGFloat = 8      // Minimum at 40% zoom
        static let overlineTextMaxSize: CGFloat = 12     // Maximum at 45%+ zoom
        
        // Minimum readable text size (below this, text will be hidden)
        static let minimumReadableTextSize: CGFloat = 6
        
        // OPTIMIZATION: Cache for text size calculations
        private static var textSizeCache: [CGFloat: CGFloat] = [:]
        private static var overlineSizeCache: [CGFloat: CGFloat] = [:]
        
        /// Calculate room text size based on zoom level (with caching)
        /// - Returns 0 if zoom is below 0.30 (hidden)
        /// - At zoom < 0.30: returns 0 (hidden)
        /// - At zoom 0.30 to 0.45: interpolates from 10pt to 18pt
        /// - At zoom 0.45 to 1.0+: stays at 18pt
        static func roomTextSize(for zoomScale: CGFloat) -> CGFloat {
            // Round to 2 decimal places for cache key
            let cacheKey = round(zoomScale * 100) / 100
            
            if let cached = textSizeCache[cacheKey] {
                return cached
            }
            
            let result: CGFloat
            if zoomScale < roomTextHideZoom {
                // Below 30%: hidden
                result = 0
            } else if zoomScale < roomTextMinZoom {
                // Between 30% and 45%: scale from 10pt to 18pt
                let progress = (zoomScale - roomTextHideZoom) / (roomTextMinZoom - roomTextHideZoom)
                result = roomTextMinSize + (roomTextMaxSize - roomTextMinSize) * progress
            } else {
                // At 45% and above: stay at 18pt
                result = roomTextMaxSize
            }
            
            textSizeCache[cacheKey] = result
            return result
        }
        
        /// Calculate overline text size based on zoom level (with caching)
        /// - Returns 0 if zoom is below 0.40 (hidden)
        /// - At zoom < 0.40: returns 0 (hidden)
        /// - At zoom 0.40 to 0.45: interpolates from 8pt to 12pt
        /// - At zoom 0.45 to 1.0+: stays at 12pt
        static func overlineTextSize(for zoomScale: CGFloat) -> CGFloat {
            // Round to 2 decimal places for cache key
            let cacheKey = round(zoomScale * 100) / 100
            
            if let cached = overlineSizeCache[cacheKey] {
                return cached
            }
            
            let result: CGFloat
            if zoomScale < overlineTextHideZoom {
                // Below 40%: hidden
                result = 0
            } else if zoomScale < roomTextMinZoom {
                // Between 40% and 45%: scale from 8pt to 12pt
                let progress = (zoomScale - overlineTextHideZoom) / (roomTextMinZoom - overlineTextHideZoom)
                result = overlineTextMinSize + (overlineTextMaxSize - overlineTextMinSize) * progress
            } else {
                // At 45% and above: stay at 12pt
                result = overlineTextMaxSize
            }
            
            overlineSizeCache[cacheKey] = result
            return result
        }
        
        /// Clear text size caches (call when needed)
        static func clearTextSizeCache() {
            textSizeCache.removeAll()
            overlineSizeCache.removeAll()
        }
        
        // Room Strokes
        static let roomStrokeWidth: CGFloat = 2
        
        // Pathway
        static let pathwayStrokeWidth: CGFloat = 2
        static let pathwayDashLength: CGFloat = 8
        static let pathwayDashGap: CGFloat = 6
        
        // Door Icons
        static let doorIconSize: CGFloat = 20
        static let doorIconInnerSize: CGFloat = 10
        
        // Arrow Icons
        static let arrowIconSize: CGFloat = 40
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
        /// 30Hz update rate - sufficient for smooth parallax while reducing CPU/battery usage
        /// (Previously 0.01 = 100Hz which caused excessive SwiftUI re-renders)
        static let updateInterval: Double = 0.033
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
