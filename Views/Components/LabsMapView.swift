//
//  LabsMapView.swift
//  Bloom Map
//
//  Native SwiftUI implementation of Labs floor plan
//  REFACTORED: Now uses proper z-index layering for labels
//

import SwiftUI

// MARK: - Labs Map View (Refactored with Layering)
struct LabsMapView: View {
    let zoomScale: CGFloat
    var isOutOfFocus: Bool = false
    var offset: CGSize = .zero
    
    var body: some View {
        ZStack {
            
            // ==========================================
            // LAYER 0: ROOM BOX STROKES (Bottom)
            // ==========================================
            Group {
                // MARK: - Habitation Rooms (Strokes)
                MapRoomBox(
                    label: "View pod 01",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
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
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 88, figmaY: 266)
                
                MapRoomBox(
                    label: "View pod 02",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 23, figmaY: 802)
                
                MapRoomBox(
                    label: "Maintenance\naccess",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .maintenance1,
                    doorIconSize: 20
                )
                .positioned(figmaX: 353, figmaY: 402)
                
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
                    label: "Dorm 02",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 818, figmaY: 1)
                
                MapRoomBox(
                    label: "Dorm 03",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1282, figmaY: 1)
                
                MapRoomBox(
                    label: "Dorm 04",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 667)
                
                MapRoomBox(
                    label: "Dorm 05",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 818, figmaY: 667)
                
                MapRoomBox(
                    label: "Dorm 06",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1282, figmaY: 667)
                
                MapRoomBox(
                    label: "Residence Coms",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2012, figmaY: 1)
                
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
                
                MapRoomBox(
                    label: "Clicker",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .strokeOnly,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2046, figmaY: 867)
                
                // MARK: - Main Rooms (Strokes)
                MapRoomBox(
                    label: "crossroads",
                    width: 464,
                    height: 464,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineColor: .white,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .maintenance1,
                    doorIconSize: 20
                )
                .positioned(figmaX: 1879, figmaY: 1132)
                
                // Main Lift (box stroke only)
                RoundedRectangle(cornerRadius: 0)
                    .stroke(Color.primary1, lineWidth: 2 / zoomScale)
                    .frame(width: 332, height: 332)
                    .position(x: 1945 + 332 / 2, y: 1727 + 332 / 2)
                
                // Main Lift inner room (empty)
                Rectangle()
                    .stroke(Color.primary1, lineWidth: 2 / zoomScale)
                    .frame(width: 198, height: 263)
                    .position(x: 198 / 2 + 2012, y: 263 / 2 + 1796)
                
                // Main Lift bottom section (darker)
                Rectangle()
                    .fill(Color.primary3)
                    .overlay(
                        Rectangle()
                            .stroke(Color.primary1, lineWidth: 2 / zoomScale)
                    )
                    .frame(width: 198, height: 66)
                    .position(x: 198 / 2 + 2012, y: 66 / 2 + 1993)
                
                MapRoomBox(
                    label: "Monitoring\nStation 02",
                    width: 200,
                    height: 200,
                    zoomScale: zoomScale,
                    strokeColor: .primary1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineColor: .white
                )
                .positioned(figmaX: 1482, figmaY: 997)
                
                // MARK: - Storage Rooms (Strokes)
                MapRoomBox(
                    label: "Secure Storage",
                    width: 329,
                    height: 329,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2545, figmaY: 803)
                
                MapRoomBox(
                    label: "Security\nCheck",
                    width: 198,
                    height: 196,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2545, figmaY: 1265)
                
                MapRoomBox(
                    label: "Transit\nMonitor",
                    width: 198,
                    height: 196,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2545, figmaY: 1461)
                
                Rectangle() // Security window
                    .fill(Color.storage1)
                    .frame(width: 182, height: 15)
                    .position(x: 182 / 2 + 2553, y: 15 / 2 + 1453)
                
                MapRoomBox(
                    label: "General Storage",
                    width: 396,
                    height: 469,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2942, figmaY: 1265)
                
                MapRoomBox(
                    label: "Cold Storage",
                    width: 396,
                    height: 193,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2942, figmaY: 1734)
                
                // MARK: - Lab Rooms (Strokes)
                MapRoomBox(
                    label: "Clicker",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1681, figmaY: 1329)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 1329)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 1925)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 2518)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 2925)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1076, figmaY: 2925)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 3011, figmaY: 2518)
                
                MapRoomBox(
                    label: "General Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 1132)
                
                MapRoomBox(
                    label: "Closed Environ Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 1725)
                
                MapRoomBox(
                    label: "Sample Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 2318)
                
                MapRoomBox(
                    label: "Sea Environ Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1679, figmaY: 2318)
                
                MapRoomBox(
                    label: "Reports",
                    width: 266,
                    height: 461,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1679, figmaY: 2925)
                
                MapRoomBox(
                    label: "Maintenance\nAccess",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .maintenance1,
                    doorIconSize: 20
                )
                .positioned(figmaX: 1679, figmaY: 1925)
                
                MapRoomBox(
                    label: "Data comms",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1482, figmaY: 3252)
                
                MapRoomBox(
                    label: "Airlock\nReuben",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1279, figmaY: 2925)
                
                MapRoomBox(
                    label: "Airlock\nSamuel",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .strokeOnly,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2808, figmaY: 2518)
            }
            .zIndex(0)  // Bottom layer - strokes
            
            // ==========================================
            // LAYER 1: PATHWAYS
            // ==========================================
            Group {
                // MARK: - Pathways to Gym
                MapPathway.vertical( // to Gym 01
                    startY: 131,
                    endY: 131 + 68,
                    x: 88,
                    doorTop: false,
                    doorBottom: false,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // to Gym 01
                    startX: 88,
                    endX: 88 + 148,
                    y: 199,
                    doorLeft: false,
                    doorRight: false,
                    doorStyle: .inverted,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Gym 01
                    startY: 199,
                    endY: 199 + 67,
                    x: 236,
                    doorTop: false,
                    doorBottom: false,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Gym 02
                    startY: 668,
                    endY: 668 + 68,
                    x: 236,
                    doorTop: false,
                    doorBottom: false,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // to Gym 02
                    startX: 88,
                    endX: 88 + 148,
                    y: 736,
                    doorLeft: false,
                    doorRight: false,
                    doorStyle: .inverted,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Gym 02
                    startY: 736,
                    endY: 736 + 67,
                    x: 88,
                    doorTop: false,
                    doorBottom: false,
                    strokeColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Gym to Maint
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
                
                // MARK: - Pathways Gym to Galley
                MapPathway.horizontal( // Gym to Galley 01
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
                
                MapPathway.horizontal( // Gym to Galley 02
                    startX: 286,
                    endX: 286 + 1726,
                    y: 611,
                    doorLeft: true,
                    doorRight: true,
                    doorStyle: .inverted,
                    strokeColor: .hab2,
                    doorOuterColor: .hab2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                // MARK: - Pathways to Dorms
                MapPathway.vertical( // to Dorm 1
                    startY: 266,
                    endY: 266 + 57,
                    x: 553,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .hab2,
                    doorOuterColor: .dark,
                    doorInnerColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Dorm 2
                    startY: 266,
                    endY: 266 + 57,
                    x: 1018,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .hab2,
                    doorOuterColor: .dark,
                    doorInnerColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Dorm 3
                    startY: 266,
                    endY: 266 + 57,
                    x: 1482,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .hab2,
                    doorOuterColor: .dark,
                    doorInnerColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Dorm 4
                    startY: 611,
                    endY: 611 + 56,
                    x: 553,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .hab2,
                    doorOuterColor: .dark,
                    doorInnerColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Dorm 5
                    startY: 611,
                    endY: 611 + 56,
                    x: 1018,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .hab2,
                    doorOuterColor: .dark,
                    doorInnerColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // to Dorm 6
                    startY: 611,
                    endY: 611 + 56,
                    x: 1482,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .hab2,
                    doorOuterColor: .dark,
                    doorInnerColor: .hab2,
                    zoomScale: zoomScale
                )
                
                // MARK: - Pathways from Galley
                MapPathway.vertical( // Galley to Coms
                    startY: 131,
                    endY: 131 + 71,
                    x: 2078,
                    doorTop: true,
                    doorBottom: true,
                    strokeColor: .hab2,
                    doorOuterColor: .dark,
                    doorInnerColor: .hab2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Galley to Clicker
                    startY: 733,
                    endY: 733 + 133,
                    x: 2111,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .hab2,
                    doorOuterColor: .hab2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Clicker to Crossroads
                    startY: 997,
                    endY: 997 + 133,
                    x: 2111,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .primary2,
                    doorOuterColor: .primary2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Crossroads to Main Lift
                    startY: 1596,
                    endY: 1596 + 133,
                    x: 2111,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .primary2,
                    doorOuterColor: .primary2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                // MARK: - Pathways from Crossroads
                MapPathway.horizontal( // Crossroads to Monitor Station 02
                    startX: 1682,
                    endX: 1682 + 197,
                    y: 1164,
                    doorLeft: true,
                    doorRight: true,
                    doorStyle: .inverted,
                    strokeColor: .primary2,
                    doorOuterColor: .primary2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Crossroads to Sec Check
                    startX: 2343,
                    endX: 2343 + 202,
                    y: 1368,
                    doorLeft: true,
                    doorRight: true,
                    doorStyle: .inverted,
                    doorStyleLeft: .airlock,
                    doorStyleRight: .airlock,
                    strokeColor: .primary2,
                    doorOuterColor: .primary2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Crossroads to Trans Monitor
                    startX: 2343,
                    endX: 2343 + 202,
                    y: 1497,
                    doorLeft: true,
                    doorRight: true,
                    doorStyle: .inverted,
                    doorStyleLeft: .airlock,
                    doorStyleRight: .airlock,
                    strokeColor: .primary2,
                    doorOuterColor: .primary2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                // MARK: - Storage Pathways
                MapPathway.horizontal( // Security check to storage
                    startX: 2743,
                    endX: 2743 + 199,
                    y: 1368,
                    doorLeft: true,
                    doorRight: true,
                    doorStyleLeft: .airlock,
                    doorStyleRight: .airlock,
                    strokeColor: .storage2,
                    doorOuterColor: .dark,
                    doorInnerColor: .storage2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Sec to secure storage
                    startY: 1132,
                    endY: 1132 + 133,
                    x: 2637,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .storage2,
                    doorOuterColor: .dark,
                    doorInnerColor: .storage2,
                    zoomScale: zoomScale
                )
                
                // MARK: - Labs Pathways
                MapPathway.horizontal( // Crossroads to labs clicker
                    startX: 1815,
                    endX: 1815 + 64,
                    y: 1396,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Airlock Samuel > Ocean Access
                    startX: 3145,
                    endX: 3145 + 132,
                    y: 2585,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .airlock,
                    doorStyleRight: .waterway,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Airlock Reuben > Ocean Access
                    startX: 944,
                    endX: 944 + 132,
                    y: 2992,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .waterway,
                    doorStyleRight: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // labs clicker to empty room
                    startX: 1617,
                    endX: 1617 + 64,
                    y: 1396,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // empty room to gen testing
                    startX: 1413,
                    endX: 1413 + 69,
                    y: 1396,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // empty room to closed environ testing
                    startX: 1413,
                    endX: 1413 + 69,
                    y: 1991,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // empty room to sample testing
                    startX: 1413,
                    endX: 1413 + 69,
                    y: 2585,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // empty room to water access
                    startX: 1413,
                    endX: 1413 + 69,
                    y: 2992,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Maint to empty room
                    startX: 1618,
                    endX: 1618 + 63,
                    y: 1992,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // empty room to sea environ testing
                    startX: 1618,
                    endX: 1618 + 63,
                    y: 2585,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // empty room to reports
                    startX: 1618,
                    endX: 1618 + 63,
                    y: 2992,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Airlock reuben to water access
                    startX: 1210,
                    endX: 1210 + 69,
                    y: 2992,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Sea Environ Testing to Airlock Sam
                    startX: 2739,
                    endX: 2739 + 69,
                    y: 2585,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Airlock Sam to empty room
                    startX: 2942,
                    endX: 2942 + 69,
                    y: 2585,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleMiddle: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .labs2,
                    doorInnerColor: .dark,
                    zoomScale: zoomScale
                )
                
                // MARK: - Vertical Labs Pathways
                MapPathway.vertical( // empty 01 to 02
                    startY: 1463,
                    endY: 1463 + 462,
                    x: 1549,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // empty 02 to 03
                    startY: 2059,
                    endY: 2059 + 459,
                    x: 1549,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // empty 03 to 04
                    startY: 2652,
                    endY: 2652 + 273,
                    x: 1549,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // empty 04 to Data comms
                    startY: 3059,
                    endY: 3059 + 193,
                    x: 1549,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .airlock,
                    strokeColor: .labs2,
                    doorOuterColor: .dark,
                    doorInnerColor: .labs2,
                    zoomScale: zoomScale
                )
            }
            .zIndex(1)  // Above room strokes
            
            // ==========================================
            // LAYER 2: STANDALONE DOORS
            // ==========================================
            Group {
                MapDoorIcon( // Pod 01 door
                    zoomScale: zoomScale,
                    style: .inverted,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: .hab2,
                    innerColor: .dark
                )
                .positioned(figmaX: 78, figmaY: 121, iconSize: 20)
                
                MapDoorIcon( // Gym door 01
                    zoomScale: zoomScale,
                    style: .inverted,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: .hab2,
                    innerColor: .dark
                )
                .positioned(figmaX: 226, figmaY: 256, iconSize: 20)
                
                MapDoorIcon( // Gym door 05
                    zoomScale: zoomScale,
                    style: .inverted,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: .hab2,
                    innerColor: .dark
                )
                .positioned(figmaX: 226, figmaY: 657, iconSize: 20)
                
                MapDoorIcon( // Storage Door
                    zoomScale: zoomScale,
                    style: .inverted,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: .storage2,
                    innerColor: .dark
                )
                .positioned(figmaX: 3226, figmaY: 1724, iconSize: 20)
            }
            .zIndex(2)  // Above pathways
            
            // ==========================================
            // LAYER 3: ROOM BOX LABELS (Top)
            // ==========================================
            Group {
                // MARK: - Habitation Rooms (Labels)
                MapRoomBox(
                    label: "View pod 01",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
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
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 88, figmaY: 266)
                
                MapRoomBox(
                    label: "View pod 02",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 23, figmaY: 802)
                
                MapRoomBox(
                    label: "Maintenance\naccess",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .maintenance1,
                    doorIconSize: 20
                )
                .positioned(figmaX: 353, figmaY: 402)
                
                MapRoomBox(
                    label: "Dorm 01",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 1)
                
                MapRoomBox(
                    label: "Dorm 02",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 818, figmaY: 1)
                
                MapRoomBox(
                    label: "Dorm 03",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1282, figmaY: 1)
                
                MapRoomBox(
                    label: "Dorm 04",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 667)
                
                MapRoomBox(
                    label: "Dorm 05",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 818, figmaY: 667)
                
                MapRoomBox(
                    label: "Dorm 06",
                    width: 399,
                    height: 265,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1282, figmaY: 667)
                
                MapRoomBox(
                    label: "Residence Coms",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2012, figmaY: 1)
                
                MapRoomBox(
                    label: "Galley",
                    width: 930,
                    height: 531,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2012, figmaY: 202)
                
                MapRoomBox(
                    label: "Clicker",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .hab1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[HABITATION]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2046, figmaY: 867)
                
                // MARK: - Main Rooms (Labels)
                MapRoomBox(
                    label: "crossroads",
                    width: 464,
                    height: 464,
                    zoomScale: zoomScale,
                    strokeColor: .main,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineColor: .white,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .maintenance1,
                    doorIconSize: 20
                )
                .positioned(figmaX: 1879, figmaY: 1132)
                
                // Main Lift (label on top)
                MapLiftIcon(
                    label: "MAIN LIFT",
                    direction: .up,
                    zoomScale: zoomScale,
                    isOutOfFocus: isOutOfFocus
                )
                .frame(width: 332, height: 332)
                .position(x: 1945 + 332 / 2, y: 1727 + 332 / 2)
                
                MapRoomBox(
                    label: "Monitoring\nStation 02",
                    width: 200,
                    height: 200,
                    zoomScale: zoomScale,
                    strokeColor: .main,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineColor: .white
                )
                .positioned(figmaX: 1482, figmaY: 997)
                
                // MARK: - Storage Rooms (Labels)
                MapRoomBox(
                    label: "Secure Storage",
                    width: 329,
                    height: 329,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2545, figmaY: 803)
                
                MapRoomBox(
                    label: "Security\nCheck",
                    width: 198,
                    height: 196,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2545, figmaY: 1265)
                
                MapRoomBox(
                    label: "Transit\nMonitor",
                    width: 198,
                    height: 196,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2545, figmaY: 1461)
                
                MapRoomBox(
                    label: "General Storage",
                    width: 396,
                    height: 469,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2942, figmaY: 1265)
                
                MapRoomBox(
                    label: "Cold Storage",
                    width: 396,
                    height: 193,
                    zoomScale: zoomScale,
                    strokeColor: .storage1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Storage]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2942, figmaY: 1734)
                
                // MARK: - Lab Rooms (Labels)
                MapRoomBox(
                    label: "Clicker",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1681, figmaY: 1329)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 1329)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 1925)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 2518)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1482, figmaY: 2925)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1076, figmaY: 2925)
                
                MapRoomBox(
                    label: "",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 3011, figmaY: 2518)
                
                MapRoomBox(
                    label: "General Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 1132)
                
                MapRoomBox(
                    label: "Closed Environ Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 1725)
                
                MapRoomBox(
                    label: "Sample Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 353, figmaY: 2318)
                
                MapRoomBox(
                    label: "Sea Environ Testing",
                    width: 1060,
                    height: 533,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1679, figmaY: 2318)
                
                MapRoomBox(
                    label: "Reports",
                    width: 266,
                    height: 461,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1679, figmaY: 2925)
                
                MapRoomBox(
                    label: "Maintenance\nAccess",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .maintenance1,
                    doorIconSize: 20
                )
                .positioned(figmaX: 1679, figmaY: 1925)
                
                MapRoomBox(
                    label: "Data comms",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1482, figmaY: 3252)
                
                MapRoomBox(
                    label: "Airlock\nReuben",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 1279, figmaY: 2925)
                
                MapRoomBox(
                    label: "Airlock\nSamuel",
                    width: 134,
                    height: 134,
                    zoomScale: zoomScale,
                    strokeColor: .labs1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    overlineText: "[Labs]",
                    overlineColor: .white
                )
                .positioned(figmaX: 2808, figmaY: 2518)
            }
            .zIndex(3)  // Top layer - labels always visible
        }
        .frame(width: Constants.Layout.floorPlanWidth, height: Constants.Layout.floorPlanHeight)
        .offset(offset)
        // REMOVED: drawingGroup() - causes memory issues when combined with FloorLayerView's drawingGroup
    }
}

// MARK: - Preview
#Preview {
    LabsMapView(zoomScale: 1.0)
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
