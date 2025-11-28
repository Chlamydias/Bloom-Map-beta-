//
//  SurfaceMapView.swift
//  Bloom Map
//
//  Native SwiftUI implementation of Surface floor plan
//  REFACTORED: Now uses proper z-index layering for labels
//

import SwiftUI

// MARK: - Surface Map View (Refactored with Layering)
struct SurfaceMapView: View {
    let zoomScale: CGFloat
    var isOutOfFocus: Bool = false
    var offset: CGSize = .zero
    
    var body: some View {
        ZStack {
            
            // ==========================================
            // LAYER 0: ROADS/PATHWAYS (Bottom-most)
            // ==========================================
            Group {
                SurfaceRoadPath()
                    .fill(Color.primary3)
            }
            .zIndex(0)  // Bottom layer - roads
            
            // ==========================================
            // LAYER 1: ROOM BOX STROKES
            // ==========================================
            Group {
                // MARK: - LANDING PAD LABEL (Top Left)
                MapRoomBox(
                    label: "DELANGE\nLANDING PAD",
                    width: 335,
                    height: 335,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 0, figmaY: 0)
                
                // MARK: - ADMIN BUILDING - Main Box
                MapRoomBox(
                    label: "ADMIN",
                    width: 222,
                    height: 454,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2107, figmaY: 269)
                
                // MARK: - ADMIN BUILDING - Top Right Annex
                MapRoomBox(
                    label: "",
                    width: 222,
                    height: 211,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .strokeOnly
                )
                .positioned(figmaX: 2365, figmaY: 269)
                
                // MARK: - ADMIN BUILDING - Top Bottom Annex
                MapRoomBox(
                    label: "",
                    width: 222,
                    height: 211,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .strokeOnly
                )
                .positioned(figmaX: 2365, figmaY: 512)
                
                // MARK: - ADMIN BUILDING - Entrance
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 143,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .strokeOnly
                )
                .positioned(figmaX: 2030, figmaY: 580)
                
                // MARK: - STORAGE BUILDING
                MapRoomBox(
                    label: "STORAGE",
                    width: 910,
                    height: 634,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2801, figmaY: 269)
                
                // MARK: - HOTEL BUILDING - Main Structure
                MapRoomBox(
                    label: "HOTEL",
                    width: 514,
                    height: 716,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2030, figmaY: 867)
                
                // MARK: - Hotel Entrance
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 143,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .strokeOnly
                )
                .positioned(figmaX: 1953, figmaY: 1440)
                
                // MARK: - Hotel exit
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 84,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .strokeOnly
                )
                .positioned(figmaX: 2544, figmaY: 1393)
                
                // MARK: - GREENHOUSE BUILDING
                MapRoomBox(
                    label: "GREENHOUSE",
                    width: 514,
                    height: 514,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2733, figmaY: 1069)
                
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 48,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .strokeOnly
                )
                .positioned(figmaX: 2762, figmaY: 1021)
                
                // MARK: - GARAGE BUILDING
                MapRoomBox(
                    label: "GARAGE",
                    width: 371,
                    height: 514,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 3340, figmaY: 1069)
                
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 48,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .strokeOnly
                )
                .positioned(figmaX: 3369, figmaY: 1021)
                
                // MARK: - CHOI LABS ACCESS LIFT (Box stroke only)
                Rectangle()
                    .stroke(Color.primary1, lineWidth: 2 / zoomScale)
                    .frame(width: 335, height: 335)
                    .position(x: 335 / 2 + 1, y: 335 / 2 + 1503)
            }
            .zIndex(1)  // Above roads
            
            // ==========================================
            // LAYER 2: DOOR ICONS
            // ==========================================
            Group {
                // MARK: - DOOR ICONS - Admin Building
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 2020, figmaY: 641, iconSize: 20)
                
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 2097, figmaY: 641, iconSize: 20)
                
                // MARK: - DOOR ICONS - Hotel
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 1943, figmaY: 1501, iconSize: 20)
                
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 2020, figmaY: 1501, iconSize: 20)
                
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 2534, figmaY: 1425, iconSize: 20)
                
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 2611, figmaY: 1425, iconSize: 20)
                
                // MARK: - DOOR ICONS - Greenhouse
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 2791, figmaY: 1011, iconSize: 20)
                
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 2791, figmaY: 1059, iconSize: 20)
                
                // MARK: - DOOR ICONS - Garage
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 3398, figmaY: 1011, iconSize: 20)
                
                MapDoorIcon(zoomScale: zoomScale, style: .inverted, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 3398, figmaY: 1059, iconSize: 20)
                
                // MARK: - Lift Door (Airlock style)
                MapDoorIcon(zoomScale: zoomScale, style: .airlock, size: 20, isOutOfFocus: isOutOfFocus)
                    .positioned(figmaX: 326, figmaY: 1660, iconSize: 20)
            }
            .zIndex(2)  // Above room strokes
            
            // ==========================================
            // LAYER 3: ROOM BOX LABELS (Top)
            // ==========================================
            Group {
                // MARK: - LANDING PAD LABEL (Top Left)
                MapRoomBox(
                    label: "DELANGE\nLANDING PAD",
                    width: 335,
                    height: 335,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 0, figmaY: 0)
                
                // MARK: - ADMIN BUILDING - Main Box
                MapRoomBox(
                    label: "ADMIN",
                    width: 222,
                    height: 454,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2107, figmaY: 269)
                
                // MARK: - ADMIN BUILDING - Top Right Annex
                MapRoomBox(
                    label: "",
                    width: 222,
                    height: 211,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .labelOnly
                )
                .positioned(figmaX: 2365, figmaY: 269)
                
                // MARK: - ADMIN BUILDING - Top Bottom Annex
                MapRoomBox(
                    label: "",
                    width: 222,
                    height: 211,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .labelOnly
                )
                .positioned(figmaX: 2365, figmaY: 512)
                
                // MARK: - ADMIN BUILDING - Entrance
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 143,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .labelOnly
                )
                .positioned(figmaX: 2030, figmaY: 580)
                
                // MARK: - STORAGE BUILDING
                MapRoomBox(
                    label: "STORAGE",
                    width: 910,
                    height: 634,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2801, figmaY: 269)
                
                // MARK: - HOTEL BUILDING - Main Structure
                MapRoomBox(
                    label: "HOTEL",
                    width: 514,
                    height: 716,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2030, figmaY: 867)
                
                // MARK: - Hotel Entrance
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 143,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .labelOnly
                )
                .positioned(figmaX: 1953, figmaY: 1440)
                
                // MARK: - Hotel exit
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 84,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .labelOnly
                )
                .positioned(figmaX: 2544, figmaY: 1393)
                
                // MARK: - GREENHOUSE BUILDING
                MapRoomBox(
                    label: "GREENHOUSE",
                    width: 514,
                    height: 514,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2733, figmaY: 1069)
                
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 48,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .labelOnly
                )
                .positioned(figmaX: 2762, figmaY: 1021)
                
                // MARK: - GARAGE BUILDING
                MapRoomBox(
                    label: "GARAGE",
                    width: 371,
                    height: 514,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 3340, figmaY: 1069)
                
                MapRoomBox(
                    label: "",
                    width: 77,
                    height: 48,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    showLabel: false,
                    renderMode: .labelOnly
                )
                .positioned(figmaX: 3369, figmaY: 1021)
                
                // MARK: - CHOI LABS ACCESS LIFT (Label on top)
                MapHexagonalLift(
                    label: "CHOI LABS\nACCESS LIFT",
                    direction: .down,
                    size: 262,
                    zoomScale: zoomScale,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 38, figmaY: 1539)
            }
            .zIndex(3)  // Top layer - labels always visible
        }
        .frame(width: Constants.Layout.floorPlanWidth, height: Constants.Layout.floorPlanHeight)
        .offset(offset)
        // REMOVED: drawingGroup() - causes memory issues when combined with FloorLayerView's drawingGroup
    }
}

// MARK: - Combined Road Path Shape (Keep as is - specific to Surface map)
struct SurfaceRoadPath: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        // Road 1: from landing pad to admin (2285x143 at 1478, 169)
        path.addRect(CGRect(
            x: 1478 - 2285/2,
            y: 169 - 143/2,
            width: 2285,
            height: 143
        ))
        
        // Road 2: back of admin (141x644)
        path.addRect(CGRect(
            x: 2621,
            y: 97.9,
            width: 141,
            height: 644
        ))
        
        // Road 3: between landing and lift roads (141x1358)
        path.addRect(CGRect(
            x: 1713,
            y: 241,
            width: 141,
            height: 1358
        ))
        
        // Road 4: between landing and lift roads (143x1358)
        path.addRect(CGRect(
            x: 493,
            y: 241,
            width: 143,
            height: 1358
        ))
        
        // Road 5: to hotel (1518x143)
        path.addRect(CGRect(
            x: 336,
            y: 1599,
            width: 1518,
            height: 143
        ))
        
        // Road 6: from hotel to greenhouse and garage (772x50)
        path.addRect(CGRect(
            x: 2674,
            y: 971,
            width: 772,
            height: 50
        ))
        
        // Road 7: above hotel (767x67)
        path.addRect(CGRect(
            x: 1854,
            y: 767,
            width: 767,
            height: 67
        ))
        
        // Road 8: back of hotel (53x735)
        path.addRect(CGRect(
            x: 2621,
            y: 742,
            width: 53,
            height: 735
        ))
        
        return path
    }
}

// MARK: - Preview
#Preview {
    SurfaceMapView(zoomScale: 1.0)
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
