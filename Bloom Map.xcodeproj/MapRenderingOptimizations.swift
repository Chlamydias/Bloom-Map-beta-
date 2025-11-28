//
//  MapRenderingOptimizations.swift
//  Bloom Map
//
//  Performance optimization utilities for map rendering
//

import SwiftUI

// MARK: - Canvas-Based Map Renderer
/// High-performance renderer for static map geometry
struct CanvasMapRenderer {
    
    /// Draws all room strokes in a single pass using Canvas
    static func drawRooms(
        context: GraphicsContext,
        rooms: [RoomGeometry],
        zoomScale: CGFloat
    ) {
        for room in rooms {
            let path = Path(CGRect(
                x: room.x,
                y: room.y,
                width: room.width,
                height: room.height
            ))
            
            context.stroke(
                path,
                with: .color(room.strokeColor),
                lineWidth: 2 / zoomScale
            )
        }
    }
    
    /// Draws all pathways in a single pass
    static func drawPathways(
        context: GraphicsContext,
        pathways: [PathwayGeometry],
        zoomScale: CGFloat
    ) {
        for pathway in pathways {
            var path = Path()
            
            if pathway.isVertical {
                path.move(to: CGPoint(x: pathway.x, y: pathway.startY))
                path.addLine(to: CGPoint(x: pathway.x, y: pathway.endY))
            } else {
                path.move(to: CGPoint(x: pathway.startX, y: pathway.y))
                path.addLine(to: CGPoint(x: pathway.endX, y: pathway.y))
            }
            
            context.stroke(
                path,
                with: .color(pathway.strokeColor),
                style: StrokeStyle(
                    lineWidth: 2 / zoomScale,
                    dash: [8 / zoomScale, 6 / zoomScale]
                )
            )
        }
    }
    
    /// Draws all door icons in a single pass
    static func drawDoors(
        context: GraphicsContext,
        doors: [DoorGeometry],
        zoomScale: CGFloat
    ) {
        for door in doors {
            let outerSize = door.size
            let innerSize = door.size / 2
            
            // Outer circle
            let outerPath = Path(ellipseIn: CGRect(
                x: door.x - outerSize / 2,
                y: door.y - outerSize / 2,
                width: outerSize,
                height: outerSize
            ))
            context.stroke(outerPath, with: .color(door.outerColor), lineWidth: 2 / zoomScale)
            
            // Inner circle
            let innerPath = Path(ellipseIn: CGRect(
                x: door.x - innerSize / 2,
                y: door.y - innerSize / 2,
                width: innerSize,
                height: innerSize
            ))
            context.fill(innerPath, with: .color(door.innerColor))
        }
    }
}

// MARK: - Geometry Models
/// Simplified geometry for Canvas rendering
struct RoomGeometry: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let width: CGFloat
    let height: CGFloat
    let strokeColor: Color
    let label: String?
    let overlineText: String?
}

struct PathwayGeometry: Identifiable {
    let id = UUID()
    let isVertical: Bool
    let x: CGFloat
    let y: CGFloat
    let startX: CGFloat
    let startY: CGFloat
    let endX: CGFloat
    let endY: CGFloat
    let strokeColor: Color
}

struct DoorGeometry: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let size: CGFloat
    let outerColor: Color
    let innerColor: Color
    let style: DoorIconStyle
}

// MARK: - View Culling
/// Viewport-aware culling to only render visible elements
struct ViewportCuller {
    let viewportBounds: CGRect
    let zoomScale: CGFloat
    let buffer: CGFloat = 200 // Render slightly outside viewport
    
    /// Returns true if the room is visible in the current viewport
    func isVisible(room: RoomGeometry) -> Bool {
        let roomBounds = CGRect(
            x: room.x,
            y: room.y,
            width: room.width,
            height: room.height
        ).insetBy(dx: -buffer, dy: -buffer)
        
        return viewportBounds.intersects(roomBounds)
    }
    
    /// Filter rooms to only those visible in viewport
    func cullRooms(_ rooms: [RoomGeometry]) -> [RoomGeometry] {
        rooms.filter { isVisible(room: $0) }
    }
}

// MARK: - Level of Detail Manager
/// Manages different rendering detail levels based on zoom
enum LevelOfDetail {
    case minimal  // < 0.3x zoom - no labels, simplified geometry
    case low      // 0.3x - 0.5x - basic labels only
    case medium   // 0.5x - 1.0x - most labels
    case high     // > 1.0x - all details
    
    static func forZoom(_ zoomScale: CGFloat) -> LevelOfDetail {
        switch zoomScale {
        case ..<0.3:
            return .minimal
        case 0.3..<0.5:
            return .low
        case 0.5..<1.0:
            return .medium
        default:
            return .high
        }
    }
    
    var shouldShowLabels: Bool {
        switch self {
        case .minimal:
            return false
        case .low, .medium, .high:
            return true
        }
    }
    
    var shouldShowOverlines: Bool {
        switch self {
        case .minimal, .low:
            return false
        case .medium, .high:
            return true
        }
    }
    
    var shouldShowDoorIcons: Bool {
        switch self {
        case .minimal, .low:
            return false
        case .medium, .high:
            return true
        }
    }
}

// MARK: - Render Cache
/// Caches rendered content to avoid recomputation
@MainActor
class MapRenderCache: ObservableObject {
    private var cachedCanvasImages: [String: Image] = [:]
    private var lastZoomLevel: LevelOfDetail?
    
    /// Get or create cached canvas render
    func getCachedRender(
        forFloor floor: Int,
        atZoom zoom: CGFloat,
        renderer: @escaping () -> Image
    ) -> Image {
        let lod = LevelOfDetail.forZoom(zoom)
        let key = "\(floor)_\(lod)"
        
        // If LOD changed, invalidate cache
        if lastZoomLevel != lod {
            cachedCanvasImages.removeAll()
            lastZoomLevel = lod
        }
        
        if let cached = cachedCanvasImages[key] {
            return cached
        }
        
        let rendered = renderer()
        cachedCanvasImages[key] = rendered
        return rendered
    }
    
    /// Clear all cached renders
    func invalidate() {
        cachedCanvasImages.removeAll()
    }
}

// MARK: - Performance Monitoring
/// Helper to measure rendering performance
struct RenderPerformanceMonitor {
    static func measure<T>(_ label: String, block: () -> T) -> T {
        let start = CACurrentMediaTime()
        let result = block()
        let end = CACurrentMediaTime()
        let duration = (end - start) * 1000
        print("⏱️ \(label): \(String(format: "%.2f", duration))ms")
        return result
    }
}
