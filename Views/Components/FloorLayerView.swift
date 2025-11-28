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
        Group {
            if floorNumber == Constants.Floors.surfaceAccessNumber {
                // Use native SwiftUI view for Surface Access
                // Pass the actual user zoom scale for counter-scaling text/strokes
                SurfaceAccessMapView(zoomScale: zoomScale)
            } else {
                // Use PDF images for other floors
                Image(assetName)
                    .resizable()
                    .scaledToFit()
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
    }
    
    // MARK: - Computed Properties
    
    /// Asset name for the floor plan image
    private var assetName: String {
        switch floorNumber {
        case Constants.Floors.maintenanceNumber:
            return Constants.Assets.FloorPlans.maintenance
        case Constants.Floors.labsNumber:
            return Constants.Assets.FloorPlans.labs
        case Constants.Floors.surfaceAccessNumber:
            return Constants.Assets.FloorPlans.surfaceAccess
        case Constants.Floors.surfaceNumber:
            return Constants.Assets.FloorPlans.surface
        default:
            return ""
        }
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
