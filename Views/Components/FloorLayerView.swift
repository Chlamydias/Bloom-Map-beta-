//
//  FloorLayerView.swift
//  Bloom Map
//
//  Renders a single floor layer with parallax effects
//

import SwiftUI

// MARK: - Floor Layer View
struct FloorLayerView: View {
    let floorNumber: Int
    let currentFloor: Int
    let motionManager: MotionManager
    let contentOffset: CGPoint
    let zoomScale: CGFloat
    
    var body: some View {
        // OPTIMIZATION: Only render visible floors
        if shouldRender {
            Group {
                switch floorNumber {
                case Constants.Floors.surfaceNumber:
                    // Use native SwiftUI view for Surface
                    SurfaceMapView(
                        zoomScale: zoomScale,
                        isOutOfFocus: isOutOfFocus,
                        offset: Constants.MapOffsets.surfaceOffset
                    )
                    
                case Constants.Floors.surfaceAccessNumber:
                    // Use native SwiftUI view for Surface Access
                    SurfaceAccessMapView(
                        zoomScale: zoomScale,
                        isOutOfFocus: isOutOfFocus,
                        offset: Constants.MapOffsets.surfaceAccessOffset
                    )
                    
                case Constants.Floors.labsNumber:
                    // Use native SwiftUI view for Labs
                    LabsMapView(
                        zoomScale: zoomScale,
                        isOutOfFocus: isOutOfFocus,
                        offset: Constants.MapOffsets.labsOffset
                    )
                    
                case Constants.Floors.maintenanceNumber:
                    // Use native SwiftUI view for Maintenance
                    MaintenanceMapView(
                        zoomScale: zoomScale,
                        isOutOfFocus: isOutOfFocus,
                        offset: Constants.MapOffsets.maintenanceOffset
                    )
                    
                default:
                    // Fallback to empty view
                    Color.clear
                }
            }
            .frame(
                width: Constants.Layout.floorPlanWidth,
                height: Constants.Layout.floorPlanHeight
            )
            .opacity(opacity)
            .blur(radius: blurRadius)
            .offset(parallaxOffset)
            .scaleEffect(parallaxScale)
            // Temporarily disable drawingGroup to debug clipping issues
            // .conditionalDrawingGroup(enabled: currentFloor == floorNumber && zoomScale >= 0.5 && zoomScale < 2.0)
        } else {
            // Don't render invisible floors at all
            Color.clear
                .frame(width: 0, height: 0)
        }
    }
    
    // MARK: - Computed Properties
    
    /// Whether this floor should be rendered at all (optimization)
    private var shouldRender: Bool {
        // Only render current floor and adjacent floor
        if currentFloor == floorNumber {
            return true
        } else if floorNumber == currentFloor + 1 {
            return true
        } else if currentFloor == Constants.Floors.maintenanceNumber && floorNumber == Constants.Floors.labsNumber {
            return true
        }
        return false
    }
    
    /// Whether this floor is out of focus (not the current floor)
    private var isOutOfFocus: Bool {
        currentFloor != floorNumber
    }
    
    /// Opacity of the floor layer based on current floor selection
    private var opacity: Double {
        if currentFloor == floorNumber {
            return 1.0
        } else if floorNumber == currentFloor + 1 {
            // Show the floor directly below (higher floor number = deeper underground)
            return Constants.Parallax.adjacentFloorOpacity
        } else if currentFloor == Constants.Floors.maintenanceNumber && floorNumber == Constants.Floors.labsNumber {
            // Special case: When on Maintenance (4), show Labs (3) above
            return Constants.Parallax.adjacentFloorOpacity
        } else {
            return 0
        }
    }
    
    /// Blur radius for non-current floors
    private var blurRadius: CGFloat {
        currentFloor == floorNumber ? 0 : Constants.Parallax.adjacentFloorBlur
    }
    
    /// Single lookup for all parallax values (replaces 4 separate switch statements)
    private var parallaxConfig: Constants.Parallax.Config {
        Constants.Parallax.config(for: floorNumber)
    }

    /// Parallax offset based on device motion and scroll position
    private var parallaxOffset: CGSize {
        let config = parallaxConfig
        let rollOffset = motionManager.roll * config.rollMultiplier
        let pitchOffset = motionManager.pitch * config.pitchMultiplier
        let contentOffsetX = contentOffset.x * config.offsetScale
        let contentOffsetY = contentOffset.y * config.offsetScale

        return CGSize(
            width: rollOffset + contentOffsetX,
            height: pitchOffset + contentOffsetY
        )
    }

    /// Parallax scale based on zoom level
    private var parallaxScale: CGFloat {
        return 1.0 + (zoomScale - 1.0) * parallaxConfig.zoomScale
    }
}

// MARK: - View Extension for Conditional DrawingGroup
extension View {
    /// Conditionally applies drawingGroup based on a boolean flag
    @ViewBuilder
    func conditionalDrawingGroup(enabled: Bool) -> some View {
        if enabled {
            self.drawingGroup(opaque: false, colorMode: .nonLinear)
        } else {
            self
        }
    }
}
