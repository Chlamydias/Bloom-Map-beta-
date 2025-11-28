//
//  LabsMapView_REFACTORED.swift
//  Bloom Map
//
//  Refactored LabsMapView with proper z-index layering
//  Copy this pattern to update your actual LabsMapView.swift
//

import SwiftUI

// MARK: - Labs Map View (Refactored)
struct LabsMapViewRefactored: View {
    let zoomScale: CGFloat
    
    var body: some View {
        ZStack {
            
            // ==========================================
            // LAYER 0: ROOM BOX STROKES (Bottom)
            // ==========================================
            Group {
                MapRoomBox(
                    label: "View pod 01",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 23, figmaY: 1)
                
                MapRoomBox(
                    label: "Gym",
                    width: 198,
                    height: 401,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 88, figmaY: 266)
                
                MapRoomBox(
                    label: "Dorm 01",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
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
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2012, figmaY: 202)
                
                // Main Lift (large box at bottom with arrow down)
                MapLiftIcon(
                    label: "MAIN LIFT",
                    direction: .up,
                    zoomScale: zoomScale
                )
                .frame(width: 332, height: 332)
                .overlay(
                    RoundedRectangle(cornerRadius: 0)
                        .stroke(Color.main, lineWidth: 2 / zoomScale)
                )
                .position(x: 1945 + 332 / 2, y: 1727 + 332 / 2)
                
                // Main Lift inner room (empty)
                Rectangle()
                    .stroke(Color.main, lineWidth: 2 / zoomScale)
                    .frame(width: 198, height: 263)
                    .position(x: 198 / 2 + 2012, y: 263 / 2 + 1796)
                
                // Main Lift bottom section (darker)
                Rectangle()
                    .fill(Color.primary3)
                    .overlay(
                        Rectangle()
                            .stroke(Color.main, lineWidth: 2 / zoomScale)
                    )
                    .frame(width: 198, height: 66)
                    .position(x: 198 / 2 + 2012, y: 66 / 2 + 1993)
                
                // ... Add ALL other room boxes with renderMode: .strokeOnly
            }
            .zIndex(0)  // Bottom layer
            
            // ==========================================
            // LAYER 1: PATHWAYS
            // ==========================================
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
                
                MapPathway.vertical(
                    startY: 199,
                    endY: 199 + 67,
                    x: 236,
                    doorTop: false,
                    doorBottom: false,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal(
                    startX: 286,
                    endX: 286 + 67,
                    y: 466,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyle: .inverted,
                    strokeColor: .hab2,
                    doorOuterColor: .hab2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal(
                    startX: 286,
                    endX: 286 + 1726,
                    y: 323,
                    doorLeft: true,
                    doorRight: true,
                    doorStyle: .inverted,
                    strokeColor: .hab2,
                    doorOuterColor: .hab2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                // ... Add ALL pathways here (both with and without doors)
            }
            .zIndex(1)  // Above room strokes
            
            // ==========================================
            // LAYER 2: STANDALONE DOORS
            // ==========================================
            Group {
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .inverted,
                    outerColor: .hab2,
                    innerColor: .dark
                )
                .positioned(figmaX: 78, figmaY: 121, iconSize: 20)
                
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .inverted,
                    outerColor: .hab2,
                    innerColor: .dark
                )
                .positioned(figmaX: 226, figmaY: 256, iconSize: 20)
                
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .inverted,
                    outerColor: .storage2,
                    innerColor: .dark
                )
                .positioned(figmaX: 3226, figmaY: 1724, iconSize: 20)
                
                // Add any standalone door icons here
                // (Doors on pathways are already included in Layer 1)
            }
            .zIndex(2)  // Above pathways
            
            // ==========================================
            // LAYER 3: ROOM BOX LABELS (Top)
            // ==========================================
            Group {
                MapRoomBox(
                    label: "View pod 01",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,  // Only render labels
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 23, figmaY: 1)
                
                MapRoomBox(
                    label: "Gym",
                    width: 198,
                    height: 401,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,  // Only render labels
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 88, figmaY: 266)
                
                MapRoomBox(
                    label: "Dorm 01",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,  // Only render labels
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
                    renderMode: .labelOnly,  // Only render labels
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2012, figmaY: 202)
                
                // ... Add ALL room boxes again with renderMode: .labelOnly
                // Copy from Layer 0, just change renderMode
            }
            .zIndex(3)  // Top layer - always visible
        }
        .frame(width: Constants.Layout.floorPlanWidth, height: Constants.Layout.floorPlanHeight)
    }
}

// MARK: - Preview
#Preview {
    LabsMapViewRefactored(zoomScale: 1.0)
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
