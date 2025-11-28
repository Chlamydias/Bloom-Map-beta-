//
//  MapPathway.swift
//  Bloom Map
//
//  Reusable pathway/corridor component for all map views
//

import SwiftUI

/// Direction of the pathway
enum PathwayDirection {
    case vertical
    case horizontal
}

/// A reusable pathway component that displays corridors and connections between rooms
struct MapPathway: View {
    let start: CGFloat
    let end: CGFloat
    let position: CGFloat  // X position for vertical, Y position for horizontal
    let direction: PathwayDirection
    let zoomScale: CGFloat
    
    // Pathway options
    var doorAtStart: Bool = false
    var doorAtEnd: Bool = false
    var doorInMiddle: Bool = false
    var doorStyle: DoorIconStyle = .standard
    
    // Door style overrides (optional - if not set, uses default doorStyle)
    var doorStyleAtStart: DoorIconStyle? = nil
    var doorStyleAtEnd: DoorIconStyle? = nil
    var doorStyleInMiddle: DoorIconStyle? = nil
    
    // Color customization
    var strokeColor: Color = .primary1
    var doorOuterColor: Color = .primary1
    var doorInnerColor: Color = .dark
    
    // Out of focus state
    var isOutOfFocus: Bool = false
    
    var body: some View {
        ZStack {
            // Dotted pathway line
            Path { path in
                switch direction {
                case .vertical:
                    path.move(to: CGPoint(x: position, y: start))
                    path.addLine(to: CGPoint(x: position, y: end))
                case .horizontal:
                    path.move(to: CGPoint(x: start, y: position))
                    path.addLine(to: CGPoint(x: end, y: position))
                }
            }
            .stroke(
                strokeColor,
                style: StrokeStyle(
                    lineWidth: 2 / zoomScale,
                    lineCap: .butt,
                    dash: [2 / zoomScale, 2 / zoomScale]
                )
            )
            
            // Start door icon
            if doorAtStart {
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: doorStyleAtStart ?? doorStyle,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: doorOuterColor,
                    innerColor: doorInnerColor
                )
                .position(
                    x: direction == .vertical ? position : start,
                    y: direction == .vertical ? start : position
                )
            }
            
            // End door icon
            if doorAtEnd {
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: doorStyleAtEnd ?? doorStyle,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: doorOuterColor,
                    innerColor: doorInnerColor
                )
                .position(
                    x: direction == .vertical ? position : end,
                    y: direction == .vertical ? end : position
                )
            }
            
            // Middle door icon
            if doorInMiddle {
                let midPoint = (start + end) / 2
                MapDoorIcon(
                    zoomScale: zoomScale,
                    style: doorStyleInMiddle ?? doorStyle,
                    isOutOfFocus: isOutOfFocus,
                    outerColor: doorOuterColor,
                    innerColor: doorInnerColor
                )
                .position(
                    x: direction == .vertical ? position : midPoint,
                    y: direction == .vertical ? midPoint : position
                )
            }
        }
    }
}

/// Convenience initializers for common pathway patterns
extension MapPathway {
    /// Create a vertical pathway
    static func vertical(
        startY: CGFloat,
        endY: CGFloat,
        x: CGFloat,
        doorTop: Bool = false,
        doorBottom: Bool = false,
        doorMiddle: Bool = false,
        doorStyle: DoorIconStyle = .standard,
        doorStyleTop: DoorIconStyle? = nil,
        doorStyleBottom: DoorIconStyle? = nil,
        doorStyleMiddle: DoorIconStyle? = nil,
        strokeColor: Color = .primary1,
        doorOuterColor: Color = .primary1,
        doorInnerColor: Color = .dark,
        isOutOfFocus: Bool = false,
        zoomScale: CGFloat
    ) -> MapPathway {
        MapPathway(
            start: startY,
            end: endY,
            position: x,
            direction: .vertical,
            zoomScale: zoomScale,
            doorAtStart: doorTop,
            doorAtEnd: doorBottom,
            doorInMiddle: doorMiddle,
            doorStyle: doorStyle,
            doorStyleAtStart: doorStyleTop,
            doorStyleAtEnd: doorStyleBottom,
            doorStyleInMiddle: doorStyleMiddle,
            strokeColor: strokeColor,
            doorOuterColor: doorOuterColor,
            doorInnerColor: doorInnerColor,
            isOutOfFocus: isOutOfFocus
        )
    }
    
    /// Create a horizontal pathway
    static func horizontal(
        startX: CGFloat,
        endX: CGFloat,
        y: CGFloat,
        doorLeft: Bool = false,
        doorRight: Bool = false,
        doorMiddle: Bool = false,
        doorStyle: DoorIconStyle = .standard,
        doorStyleLeft: DoorIconStyle? = nil,
        doorStyleRight: DoorIconStyle? = nil,
        doorStyleMiddle: DoorIconStyle? = nil,
        strokeColor: Color = .primary1,
        doorOuterColor: Color = .primary1,
        doorInnerColor: Color = .dark,
        isOutOfFocus: Bool = false,
        zoomScale: CGFloat
    ) -> MapPathway {
        MapPathway(
            start: startX,
            end: endX,
            position: y,
            direction: .horizontal,
            zoomScale: zoomScale,
            doorAtStart: doorLeft,
            doorAtEnd: doorRight,
            doorInMiddle: doorMiddle,
            doorStyle: doorStyle,
            doorStyleAtStart: doorStyleLeft,
            doorStyleAtEnd: doorStyleRight,
            doorStyleInMiddle: doorStyleMiddle,
            strokeColor: strokeColor,
            doorOuterColor: doorOuterColor,
            doorInnerColor: doorInnerColor,
            isOutOfFocus: isOutOfFocus
        )
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        Color.crtBackground
        
        // Vertical pathway with different door styles at each position
        MapPathway.vertical(
            startY: 100,
            endY: 300,
            x: 150,
            doorTop: true,
            doorBottom: true,
            doorMiddle: true,
            doorStyleTop: .airlock,          // Airlock at top
            doorStyleBottom: .maintenanceHatch, // Maintenance hatch at bottom
            doorStyleMiddle: .inverted,      // Inverted in middle
            strokeColor: .primary1,
            doorOuterColor: .primary1,
            doorInnerColor: .dark,
            zoomScale: 1.0
        )
        
        // Horizontal pathway with mixed door styles
        MapPathway.horizontal(
            startX: 100,
            endX: 300,
            y: 400,
            doorLeft: true,
            doorRight: true,
            doorMiddle: true,
            doorStyleLeft: .standard,        // Standard left
            doorStyleRight: .airlock,        // Airlock right
            doorStyleMiddle: .maintenanceHatch, // Hatch in middle
            strokeColor: .primary1,
            doorOuterColor: .primary1,
            doorInnerColor: .dark,
            zoomScale: 1.0
        )
        
        // Vertical pathway using default door style (no overrides)
        MapPathway.vertical(
            startY: 100,
            endY: 300,
            x: 350,
            doorTop: true,
            doorBottom: true,
            doorMiddle: true,
            doorStyle: .inverted,  // All doors use this style
            strokeColor: .primary1,
            doorOuterColor: .dark,
            doorInnerColor: .primary1,
            zoomScale: 1.0
        )
        
        // Add labels
        Text("Mixed Styles")
            .font(.caption)
            .foregroundColor(.white)
            .position(x: 150, y: 50)
        
        Text("Mixed Horizontal")
            .font(.caption)
            .foregroundColor(.white)
            .position(x: 200, y: 450)
        
        Text("All Inverted")
            .font(.caption)
            .foregroundColor(.white)
            .position(x: 350, y: 50)
    }
    .frame(width: 500, height: 500)
    .preferredColorScheme(.dark)
}
