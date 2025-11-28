//
//  OptimizedLabsMapView.swift
//  Bloom Map
//
//  OPTIMIZED: Reduced view hierarchy complexity using Canvas for static elements
//

import SwiftUI

// MARK: - Optimized Labs Map View
struct OptimizedLabsMapView: View {
    let zoomScale: CGFloat
    var isOutOfFocus: Bool = false
    var offset: CGSize = .zero
    
    // Cache room configurations to avoid recreating them
    private let roomConfigs = RoomConfigCache.labs
    
    var body: some View {
        ZStack {
            // ==========================================
            // LAYER 0: STATIC GEOMETRY (Canvas-based)
            // ==========================================
            // Render all static strokes and pathways using Canvas
            // This is much more efficient than individual Shape views
            Canvas { context, size in
                // Draw room strokes
                for config in roomConfigs {
                    drawRoomStroke(context: context, config: config, zoomScale: zoomScale)
                }
                
                // Draw pathways
                drawPathways(context: context, zoomScale: zoomScale)
                
                // Draw doors
                drawDoors(context: context, zoomScale: zoomScale)
            }
            .frame(width: Constants.Layout.floorPlanWidth, height: Constants.Layout.floorPlanHeight)
            .zIndex(0)
            
            // ==========================================
            // LAYER 1: DYNAMIC LABELS (View-based)
            // ==========================================
            // Only render labels when not out of focus and at sufficient zoom
            if !isOutOfFocus && shouldShowLabels {
                LabelsOverlay(
                    roomConfigs: roomConfigs,
                    zoomScale: zoomScale
                )
                .zIndex(1)
            }
        }
        .frame(width: Constants.Layout.floorPlanWidth, height: Constants.Layout.floorPlanHeight)
        .offset(offset)
        .drawingGroup() // Flatten the view hierarchy into a single layer
    }
    
    // Only show labels when zoom is sufficient
    private var shouldShowLabels: Bool {
        zoomScale >= Constants.MapStyling.roomTextHideZoom
    }
    
    // MARK: - Canvas Drawing Functions
    
    private func drawRoomStroke(context: GraphicsContext, config: RoomConfig, zoomScale: CGFloat) {
        let rect = CGRect(
            x: config.x,
            y: config.y,
            width: config.width,
            height: config.height
        )
        
        let path = Path(rect)
        context.stroke(
            path,
            with: .color(config.strokeColor),
            lineWidth: 2 / zoomScale
        )
    }
    
    private func drawPathways(context: GraphicsContext, zoomScale: CGFloat) {
        // Draw all pathways in one pass
        // This is significantly faster than individual MapPathway views
        // TODO: Implement pathway drawing
    }
    
    private func drawDoors(context: GraphicsContext, zoomScale: CGFloat) {
        // Draw all door icons in one pass
        // TODO: Implement door icon drawing
    }
}

// MARK: - Room Configuration Cache
/// Pre-computed room configurations to avoid recreating them on every render
enum RoomConfigCache {
    static let labs: [RoomConfig] = [
        // Habitation Rooms
        RoomConfig(x: 23, y: 1, width: 130, height: 130, label: "View pod 01", strokeColor: .hab1),
        RoomConfig(x: 88, y: 266, width: 198, height: 401, label: "Gym", strokeColor: .hab1),
        // ... Add all room configurations here
    ]
    
    static let maintenance: [RoomConfig] = [
        // ... Add all maintenance room configurations
    ]
    
    static let surface: [RoomConfig] = [
        // ... Add all surface room configurations
    ]
    
    static let surfaceAccess: [RoomConfig] = [
        // ... Add all surface access room configurations
    ]
}

// MARK: - Room Configuration Model
struct RoomConfig {
    let x: CGFloat
    let y: CGFloat
    let width: CGFloat
    let height: CGFloat
    let label: String
    let strokeColor: Color
    var overlineText: String? = nil
    var showDoorIcon: Bool = false
    var doorIconStyle: DoorIconStyle = .standard
}

// MARK: - Optimized Labels Overlay
/// Separate view for labels that only renders when visible
struct LabelsOverlay: View {
    let roomConfigs: [RoomConfig]
    let zoomScale: CGFloat
    
    var body: some View {
        // Use ForEach with visible rooms only
        ForEach(visibleRooms, id: \.label) { config in
            RoomLabel(config: config, zoomScale: zoomScale)
                .position(x: config.x + config.width / 2, y: config.y + config.height / 2)
        }
    }
    
    // Only render labels for rooms that would be visible at this zoom level
    private var visibleRooms: [RoomConfig] {
        roomConfigs.filter { config in
            // Add culling logic here based on viewport bounds
            true // Simplified for now
        }
    }
}

// MARK: - Optimized Room Label
struct RoomLabel: View {
    let config: RoomConfig
    let zoomScale: CGFloat
    
    var body: some View {
        VStack(spacing: 0) {
            if let overline = config.overlineText {
                Text(overline.uppercased())
                    .font(.system(size: Constants.MapStyling.overlineTextSize(for: zoomScale) / zoomScale, 
                                  weight: .regular, 
                                  design: .monospaced))
                    .foregroundColor(.white.opacity(0.8))
            }
            
            Text(config.label.uppercased())
                .font(.system(size: Constants.MapStyling.roomTextSize(for: zoomScale) / zoomScale,
                              weight: .bold,
                              design: .monospaced))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
        }
        .padding(4 / zoomScale)
        .background(Color.dark)
    }
}

// MARK: - Preview
#Preview {
    OptimizedLabsMapView(zoomScale: 1.0)
        .background(Color.crtBackground)
        .preferredColorScheme(.dark)
}
