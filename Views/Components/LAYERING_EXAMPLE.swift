//
//  LAYERING_EXAMPLE.swift
//  Bloom Map
//
//  Example showing how to layer MapRoomBox strokes, pathways, doors, and labels
//

import SwiftUI

/// Example of properly layered map view
/// Copy this pattern to your actual map views (LabsMapView, SurfaceMapView, etc.)
struct LayeredMapExample: View {
    let zoomScale: CGFloat
    
    var body: some View {
        ZStack {
            // LAYER 0: Room Box Strokes (Bottom)
            // These appear behind everything else
            Group {
                MapRoomBox(
                    label: "Dorm 01",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,  // Only render the stroke
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 1)
                
                MapRoomBox(
                    label: "Galley",
                    width: 930,
                    height: 531,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,  // Only render the stroke
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2012, figmaY: 202)
                
                // Add all other room boxes with renderMode: .strokeOnly
            }
            .zIndex(0)  // Bottom layer
            
            // LAYER 1: Pathways
            Group {
                MapPathway.vertical(
                    startY: 131,
                    endY: 131 + 68,
                    x: 88,
                    doorTop: false,
                    doorBottom: false,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal(
                    startX: 88,
                    endX: 88 + 148,
                    y: 199,
                    doorLeft: false,
                    doorRight: false,
                    doorStyle: .inverted,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                // Add all pathways here
            }
            .zIndex(1)  // Above room strokes
            
            // LAYER 2: Standalone Doors (if any)
            Group {
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .inverted,
                    outerColor: .hab2,
                    innerColor: .dark
                )
                .positioned(figmaX: 78, figmaY: 121, iconSize: 20)
                
                // Add standalone door icons here
            }
            .zIndex(2)  // Above pathways
            
            // LAYER 3: Room Box Labels (Top)
            // These appear above everything
            Group {
                MapRoomBox(
                    label: "Dorm 01",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,  // Only render the label
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 1)
                
                MapRoomBox(
                    label: "Galley",
                    width: 930,
                    height: 531,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,  // Only render the label
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2012, figmaY: 202)
                
                // Add all other room boxes with renderMode: .labelOnly
                // Use the SAME parameters as in Layer 0, just change renderMode
            }
            .zIndex(3)  // Top layer - labels always visible
        }
        .frame(width: Constants.Layout.floorPlanWidth, height: Constants.Layout.floorPlanHeight)
    }
}

// MARK: - How to Apply This Pattern

/*
 TO UPDATE YOUR MAP VIEWS:
 
 1. Find all MapRoomBox declarations in your map view (e.g., LabsMapView)
 
 2. Wrap them in a Group with .zIndex(0) and add renderMode: .strokeOnly:
 
    Group {
        MapRoomBox(..., renderMode: .strokeOnly)
        MapRoomBox(..., renderMode: .strokeOnly)
    }
    .zIndex(0)
 
 3. Wrap all pathways in a Group with .zIndex(1):
 
    Group {
        MapPathway.vertical(...)
        MapPathway.horizontal(...)
    }
    .zIndex(1)
 
 4. Wrap all standalone doors in a Group with .zIndex(2):
 
    Group {
        MapDoorIcon(...)
        MapDoorIcon(...)
    }
    .zIndex(2)
 
 5. Copy ALL MapRoomBox declarations again, but change renderMode to .labelOnly:
 
    Group {
        MapRoomBox(..., renderMode: .labelOnly)
        MapRoomBox(..., renderMode: .labelOnly)
    }
    .zIndex(3)
 
 NOTE: You'll have each MapRoomBox declared TWICE:
 - Once with renderMode: .strokeOnly in Layer 0
 - Once with renderMode: .labelOnly in Layer 3
 
 This separation gives you complete control over layering!
 */

// MARK: - Preview
#Preview {
    LayeredMapExample(zoomScale: 1.0)
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
