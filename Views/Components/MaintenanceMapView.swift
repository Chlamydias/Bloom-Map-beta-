//
//  MaintenanceMapView.swift
//  Bloom Map
//
//  Native SwiftUI implementation of Maintenance floor plan
//  REFACTORED: Uses proper z-index layering for labels
//

import SwiftUI

// MARK: - Maintenance Map View (Refactored with Layering)
struct MaintenanceMapView: View {
    let zoomScale: CGFloat
    let isOutOfFocus: Bool
    var offset: CGSize = .zero
    
    var body: some View {
        ZStack {
            
            // ==========================================
            // LAYER 0: ROOM BOX STROKES (Bottom)
            // ==========================================
            Group {
                // MARK: - Main Rooms (Strokes)
                MapRoomBox(
                    label: "Data Storage",
                    width: 268,
                    height: 462,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1995, figmaY: 2859)
                
                MapRoomBox(
                    label: "Crossroads\nAccess",
                    width: 250,
                    height: 249,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .primary1,
                    doorIconSize: 24
                )
                .positioned(figmaX: 2302, figmaY: 1174)
                
                MapRoomBox(
                    label: "Storage\nPump",
                    width: 180,
                    height: 179,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 3371, figmaY: 1209)
                
                MapRoomBox(
                    label: "Status\nRoom",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2625, figmaY: 338)
                
                MapRoomBox(
                    label: "Power Generator",
                    width: 502,
                    height: 531,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2755, figmaY: 137)
                
                MapRoomBox(
                    label: "Electrolysis Chamber",
                    width: 402,
                    height: 402,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2755, figmaY: 713)
                
                MapRoomBox(
                    label: "Airlock\nGodiva",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2876, figmaY: 1406)
                
                // Empty room below Airlock Godiva
                MapRoomBox(
                    label: "",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    showLabel: false,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2876, figmaY: 1581)
                
                // MARK: - Habitation Pumps Rooms (Strokes)
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 799, figmaY: 1)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1997, figmaY: 1)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 799, figmaY: 672)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1997, figmaY: 672)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1256, figmaY: 1275)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1256, figmaY: 1866)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1256, figmaY: 2457)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1995, figmaY: 2457)
                
                // MARK: - Special Rooms (Strokes)
                MapRoomBox(
                    label: "Habitation\naccess",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .hab1,
                    doorIconSize: 24
                )
                .positioned(figmaX: 669, figmaY: 337)
                
                // Empty room (left of Habitation access)
                MapRoomBox(
                    label: "",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    showLabel: false,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 275, figmaY: 337)
                
                MapRoomBox(
                    label: "Airlock\nQuanji",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 472, figmaY: 337)
                
                MapRoomBox(
                    label: "Laboratory\nAccess",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .strokeOnly,
                    isOutOfFocus: isOutOfFocus,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .labs1,
                    doorIconSize: 24
                )
                .positioned(figmaX: 1995, figmaY: 1866)
            }
            .zIndex(0)  // Bottom layer - strokes
            
            // ==========================================
            // LAYER 1: PATHWAYS
            // ==========================================
            Group {
                // MARK: - Main Vertical Pathways
                MapPathway.vertical( // Status room to electro
                    startY: 468,
                    endY: 468 + 447,
                    x: 2690,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Main verticle path
                    startY: 403,
                    endY: 403 + 2641,
                    x: 1690,
                    doorTop: false,
                    doorBottom: true,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Airlock Godiva to exit
                    startY: 1536,
                    endY: 1536 + 45,
                    x: 2940,
                    doorTop: false,
                    doorBottom: false,
                    doorMiddle: true,
                    strokeColor: .maintenance2,
                    doorOuterColor: .maintenance2,
                    doorInnerColor: .dark,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                // MARK: - Main Horizontal Pathways
                MapPathway.horizontal( // Maint access > Status room
                    startX: 799,
                    endX: 799 + 1826,
                    y: 403,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .standard,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Exit > Airlock Quanji
                    startX: 405,
                    endX: 405 + 67,
                    y: 403,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .airlock,
                    strokeColor: .maintenance2,
                    doorOuterColor: .maintenance2,
                    doorInnerColor: .dark,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Hab > Airlock Quanji
                    startX: 602,
                    endX: 602 + 67,
                    y: 401,
                    doorLeft: false,
                    doorRight: false,
                    doorMiddle: true,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .airlock,
                    strokeColor: .maintenance2,
                    doorOuterColor: .maintenance2,
                    doorInnerColor: .dark,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Airlock Quanji > Ocean Access (pathway only - left door separate)
                    startX: 143,
                    endX: 143 + 132,
                    y: 403,
                    doorLeft: false,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .waterway,
                    doorStyleRight: .airlock,
                    doorStyleMiddle: .airlock,
                    strokeColor: .maintenance2,
                    doorOuterColor: .maintenance2,
                    doorInnerColor: .dark,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Status room > Electro
                    startX: 2690,
                    endX: 2690 + 65,
                    y: 914,
                    doorLeft: false,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .waterway,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .airlock,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Pump > Crossroads Access
                    startX: 1386,
                    endX: 1386 + 916,
                    y: 1340,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .airlock,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Pump > Lab Access
                    startX: 1386,
                    endX: 1386 + 609,
                    y: 1926,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: true,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .standard,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Pump > Pump
                    startX: 1386,
                    endX: 1386 + 609,
                    y: 2515,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: true,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .standard,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Main verticle path > Data storage
                    startX: 1690,
                    endX: 1690 + 305,
                    y: 3044,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .standard,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.horizontal( // Crossroads Access > Storage
                    startX: 2552,
                    endX: 2552 + 819,
                    y: 1299,
                    doorLeft: true,
                    doorRight: true,
                    doorMiddle: false,
                    doorStyleLeft: .standard,
                    doorStyleRight: .standard,
                    doorStyleMiddle: .standard,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Airlock Godiva (bottom door separate for color inversion)
                    startY: 1299,
                    endY: 1299 + 107,
                    x: 2940,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Airlock Godiva > Ocean Access
                    startY: 1711,
                    endY: 1711 + 132,
                    x: 2940,
                    doorTop: true,
                    doorBottom: true,
                    doorStyleTop: .airlock,
                    doorStyleBottom: .waterway,
                    strokeColor: .maintenance2,
                    doorOuterColor: .maintenance2,
                    doorInnerColor: .dark,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Hab pump 1 to hab pump 2 top
                    startY: 131,
                    endY: 131 + 272,
                    x: 864,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Hab pump 1 to hab pump 2 bottom
                    startY: 403,
                    endY: 403 + 269,
                    x: 864,
                    doorTop: true,
                    doorBottom: true,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Hab pump 3 to hab pump 4 top
                    startY: 131,
                    endY: 131 + 272,
                    x: 2062,
                    doorTop: true,
                    doorBottom: false,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
                
                MapPathway.vertical( // Hab pump 3 to hab pump 4 bottom
                    startY: 403,
                    endY: 403 + 269,
                    x: 2062,
                    doorTop: true,
                    doorBottom: true,
                    strokeColor: .maintenance2,
                    doorOuterColor: .dark,
                    doorInnerColor: .maintenance2,
                    isOutOfFocus: isOutOfFocus,
                    zoomScale: zoomScale
                )
            }
            .zIndex(1)  // Above room strokes
            
            // ==========================================
            // MARK: - LAYER 2: STANDALONE DOORS & ICONS
            // ==========================================
            Group {
                // Waterway door (inverted colors) - Ocean Access left side
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .waterway,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: .maintenance2,
                    innerColor: .dark
                )
                .position(x: 143, y: 403)
                
                // Standard door - Main vertical path top
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .standard,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: .dark,
                    innerColor: .maintenance2
                )
                .position(x: 1690, y: 403)
                
                // Airlock door (inverted colors) - Airlock Godiva bottom
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: .airlock,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: .maintenance2,
                    innerColor: .dark
                )
                .position(x: 2940, y: 1299 + 107)
            }
            .zIndex(2)  // Above pathways, below labels
            
            // ==========================================
            // LAYER 3: ROOM BOX LABELS (Top)
            // ==========================================
            Group {
                // MARK: - Main Rooms (Labels)
                MapRoomBox(
                    label: "Data\nStorage",
                    width: 268,
                    height: 462,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1995, figmaY: 2859)
                
                MapRoomBox(
                    label: "Crossroads\nAccess",
                    width: 250,
                    height: 249,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .primary1,
                    doorIconSize: 24
                )
                .positioned(figmaX: 2302, figmaY: 1174)
                
                MapRoomBox(
                    label: "Storage\nPump",
                    width: 180,
                    height: 179,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 3371, figmaY: 1209)
                
                MapRoomBox(
                    label: "Status\nRoom",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2625, figmaY: 338)
                
                MapRoomBox(
                    label: "Power\nGenerator",
                    width: 502,
                    height: 531,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2755, figmaY: 137)
                
                MapRoomBox(
                    label: "Electrolysis\nChamber",
                    width: 402,
                    height: 402,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2755, figmaY: 713)
                
                MapRoomBox(
                    label: "Airlock\nGodiva",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2876, figmaY: 1406)
                
                // Empty room below Airlock Godiva
                MapRoomBox(
                    label: "",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    showLabel: false,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 2876, figmaY: 1581)
                
                // MARK: - Habitation Pumps Rooms (Labels)
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 799, figmaY: 1)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1997, figmaY: 1)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 799, figmaY: 672)
                
                MapRoomBox(
                    label: "Habitation\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1997, figmaY: 672)
                
                MapRoomBox(
                    label: "Lab\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1256, figmaY: 1275)
                
                MapRoomBox(
                    label: "Lab\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1256, figmaY: 1866)
                
                MapRoomBox(
                    label: "Lab\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1256, figmaY: 2457)
                
                MapRoomBox(
                    label: "Lab\nPumps",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 1995, figmaY: 2457)
                
                // MARK: - Special Rooms (Labels)
                MapRoomBox(
                    label: "Habitation\naccess",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .hab1,
                    doorIconSize: 24
                )
                .positioned(figmaX: 669, figmaY: 337)
                
                // Empty room (left of Habitation access)
                MapRoomBox(
                    label: "",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    showLabel: false,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 275, figmaY: 337)
                
                MapRoomBox(
                    label: "Airlock\nQuanji",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus
                )
                .positioned(figmaX: 472, figmaY: 337)
                
                MapRoomBox(
                    label: "Laboratory\nAccess",
                    width: 130,
                    height: 130,
                    zoomScale: zoomScale,
                    strokeColor: .maintenance1,
                    renderMode: .labelOnly,
                    isOutOfFocus: isOutOfFocus,
                    showDoorIcon: true,
                    doorIconStyle: .maintenanceHatch,
                    doorIconColor: .labs1,
                    doorIconSize: 24
                )
                .positioned(figmaX: 1995, figmaY: 1866)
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
    MaintenanceMapView(zoomScale: 1.0, isOutOfFocus: false)
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
