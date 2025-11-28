# Map View Layering Guide

## Overview
To achieve proper z-index layering where room labels appear above doors and pathways, but room strokes appear below, we need to render MapRoomBox components twice - once for strokes, once for labels.

## Z-Index Stack Order (Bottom to Top)
1. **Layer 0** (z-index 0): Room box strokes
2. **Layer 1** (z-index 1): Pathways (corridors/halls)
3. **Layer 2** (z-index 2): Standalone door icons
4. **Layer 3** (z-index 3): Room box labels (text + overlines)

## Changes Made

### MapRoomBox.swift
- Added `MapRoomBoxRenderMode` enum with three modes:
  - `.all` - Render both stroke and labels (default)
  - `.strokeOnly` - Only render the stroke rectangle
  - `.labelOnly` - Only render the text labels
- Added `renderMode` parameter to MapRoomBox (defaults to `.all` for backward compatibility)
- Modified body to respect the renderMode setting

### How to Update Your Map Views

1. **Organize into 4 Groups** in your ZStack:

```swift
ZStack {
    // Layer 0: Strokes
    Group {
        // All MapRoomBox with renderMode: .strokeOnly
    }
    .zIndex(0)
    
    // Layer 1: Pathways
    Group {
        // All MapPathway components
    }
    .zIndex(1)
    
    // Layer 2: Doors
    Group {
        // All standalone MapDoorIcon components
    }
    .zIndex(2)
    
    // Layer 3: Labels
    Group {
        // All MapRoomBox with renderMode: .labelOnly
    }
    .zIndex(3)
}
```

2. **Duplicate Your Room Boxes**:
   - Copy all MapRoomBox declarations from your current view
   - Put one set in Layer 0 with `renderMode: .strokeOnly`
   - Put the same set in Layer 3 with `renderMode: .labelOnly`
   - Everything else stays the same (label, width, height, colors, position, etc.)

3. **Example**:

```swift
// Layer 0 (Strokes)
MapRoomBox(
    label: "Gym",
    width: 198,
    height: 401,
    zoomScale: zoomScale,
    strokeColor: .hab1,
    renderMode: .strokeOnly,  // Add this
    overlineText: "[HABITATION]",
    overlineColor: .white
)
.positioned(figmaX: 88, figmaY: 266)

// Layer 3 (Labels) - Same parameters, different renderMode
MapRoomBox(
    label: "Gym",
    width: 198,
    height: 401,
    zoomScale: zoomScale,
    strokeColor: .hab1,
    renderMode: .labelOnly,  // Add this
    overlineText: "[HABITATION]",
    overlineColor: .white
)
.positioned(figmaX: 88, figmaY: 266)
```

## Files to Update
- [ ] `LabsMapView.swift` - See `LabsMapView_REFACTORED.swift` for example
- [ ] `SurfaceMapView.swift`
- [ ] `SurfaceAccessMapView.swift`
- [ ] Any other custom map views

## Reference Files
- `LAYERING_EXAMPLE.swift` - Simple demonstration of the pattern
- `LabsMapView_REFACTORED.swift` - Partial refactor of LabsMapView showing the pattern

## Testing
After refactoring:
1. Build and run the app
2. Navigate to each map view
3. Zoom in/out to verify labels stay on top at all zoom levels
4. Verify the visual stacking order:
   - Room labels should be clearly visible on top
   - Doors should appear over pathways
   - Pathways should appear over room strokes
   - Room strokes should be at the bottom

## Notes
- The existing code still works! `renderMode` defaults to `.all` so any MapRoomBox without the parameter will render normally
- This is a visual-only change - no functional changes to the components
- The same MapRoomBox is rendered twice per room (once for stroke, once for label), but with SwiftUI's efficient rendering this has minimal performance impact
