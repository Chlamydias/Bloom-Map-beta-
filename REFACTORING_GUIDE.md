# Map Components Refactoring Guide

## Overview

This refactoring extracts reusable map components from `SurfaceAccessMapView` and `SurfaceMapView` into standalone, configurable components that can be used across all map views in your project.

## What Was Refactored

### Before
- **Duplicated code**: Each map view had its own versions of similar components
- **Not reusable**: Components were nested inside map view files
- **Inconsistent styling**: Minor differences between similar components

### After
- **Reusable components**: All map elements are now in `MapComponents/` folder
- **Consistent API**: All components follow similar patterns and conventions
- **Flexible styling**: Components accept parameters for customization
- **Zoom-aware**: All components automatically scale based on zoom level

## New Reusable Components

All components are located in: `/Views/Components/MapComponents/`

### 1. MapRoomBox
A rectangular room component with optional label.

**Usage:**
```swift
MapRoomBox(
    label: "ADMIN",
    width: 222,
    height: 454,
    zoomScale: zoomScale
)
.position(x: 2218, y: 496)
```

**Parameters:**
- `label: String` - Text to display (supports `\n` for multi-line)
- `width: CGFloat` - Room width
- `height: CGFloat` - Room height  
- `zoomScale: CGFloat` - Current zoom level
- `strokeColor: Color` - Border color (default: `.coralRed`)
- `backgroundColor: Color` - Label background (default: `.crtBackground`)
- `showLabel: Bool` - Whether to show label (default: `true`)

**Examples:**
```swift
// Basic labeled room
MapRoomBox(
    label: "SECURITY\nGATE",
    width: 198,
    height: 196,
    zoomScale: zoomScale
)
.position(x: 496, y: 600)

// Room without label (structural element)
MapRoomBox(
    label: "",
    width: 77,
    height: 143,
    zoomScale: zoomScale,
    showLabel: false
)
.position(x: 2030, y: 580)
```

---

### 2. MapDoorIcon
Door icons with three style variants.

**Usage:**
```swift
MapDoorIcon(
    zoomScale: zoomScale, 
    style: .standard
)
.position(x: 200, y: 300)
```

**Parameters:**
- `zoomScale: CGFloat` - Current zoom level
- `style: DoorIconStyle` - Icon style variant
  - `.standard` - Coral circle with black center (default)
  - `.inverted` - Black circle with coral center
  - `.airlock` - Larger double-circle style
- `size: CGFloat` - Base icon size (default: `20`, airlock: `46`)

**Examples:**
```swift
// Standard door
MapDoorIcon(zoomScale: zoomScale, style: .standard)
    .position(x: 496, y: 327)

// Inverted door (for surface buildings)
MapDoorIcon(zoomScale: zoomScale, style: .inverted)
    .position(x: 2020, y: 641)

// Airlock door
MapDoorIcon(zoomScale: zoomScale, style: .airlock, size: 46)
    .position(x: 336, y: 1670)
```

---

### 3. MapPathway
Corridors/pathways with optional doors at endpoints.

**Usage:**
```swift
// Vertical pathway
MapPathway.vertical(
    startY: 698,
    endY: 1095,
    x: 496,
    doorTop: true,
    doorBottom: true,
    zoomScale: zoomScale
)

// Horizontal pathway
MapPathway.horizontal(
    startX: 198,
    endX: 357,
    y: 789,
    doorLeft: true,
    zoomScale: zoomScale
)
```

**Parameters for Vertical:**
- `startY: CGFloat` - Top Y coordinate
- `endY: CGFloat` - Bottom Y coordinate
- `x: CGFloat` - X position
- `doorTop: Bool` - Show door at top (default: `false`)
- `doorBottom: Bool` - Show door at bottom (default: `false`)
- `doorStyle: DoorIconStyle` - Style of doors (default: `.standard`)
- `zoomScale: CGFloat` - Current zoom level

**Parameters for Horizontal:**
- `startX: CGFloat` - Left X coordinate
- `endX: CGFloat` - Right X coordinate
- `y: CGFloat` - Y position
- `doorLeft: Bool` - Show door at left (default: `false`)
- `doorRight: Bool` - Show door at right (default: `false`)
- `doorStyle: DoorIconStyle` - Style of doors (default: `.standard`)
- `zoomScale: CGFloat` - Current zoom level

**Examples:**
```swift
// Pathway with doors at both ends
MapPathway.vertical(
    startY: 327,
    endY: 502,
    x: 496,
    doorTop: true,
    doorBottom: true,
    zoomScale: zoomScale
)

// Pathway with inverted doors
MapPathway.horizontal(
    startX: 100,
    endX: 300,
    y: 400,
    doorLeft: true,
    doorRight: true,
    doorStyle: .inverted,
    zoomScale: zoomScale
)

// Simple pathway without doors
MapPathway.vertical(
    startY: 100,
    endY: 300,
    x: 350,
    zoomScale: zoomScale
)
```

---

### 4. MapLiftIcon
Elevator/lift indicators with directional arrows.

**Usage:**
```swift
MapLiftIcon(
    label: "SURFACE LIFT",
    direction: .up,
    zoomScale: zoomScale
)
```

**Parameters:**
- `label: String` - Lift label text (supports `\n`)
- `direction: LiftDirection` - Arrow direction
  - `.up` - Up arrow
  - `.down` - Down arrow
  - `.both` - Both arrows
- `zoomScale: CGFloat` - Current zoom level
- `iconColor: Color` - Arrow color (default: `.coralRed`)
- `showLabel: Bool` - Whether to show label (default: `true`)

**Examples:**
```swift
// Surface lift going up
MapLiftIcon(
    label: "SURFACE LIFT",
    direction: .up,
    zoomScale: zoomScale
)
.frame(width: 330, height: 326)
.overlay(
    RoundedRectangle(cornerRadius: 0)
        .stroke(Color.coralRed, lineWidth: 2 / zoomScale)
)
.position(x: 496, y: 164)

// Main lift going down
MapLiftIcon(
    label: "MAIN LIFT",
    direction: .down,
    zoomScale: zoomScale
)
.position(x: 496, y: 1259)
```

---

### 5. MapHexagonalLift
Specialized hexagonal lift display (like Choi Labs Access).

**Usage:**
```swift
MapHexagonalLift(
    label: "CHOT LABS\nACCESS LIFT",
    direction: .down,
    size: 262,
    zoomScale: zoomScale
)
.position(x: 169, y: 1670)
```

**Parameters:**
- `label: String` - Lift label (supports `\n`)
- `direction: LiftDirection` - Arrow direction (`.up`, `.down`, `.both`)
- `size: CGFloat` - Hexagon size
- `zoomScale: CGFloat` - Current zoom level
- `strokeColor: Color` - Border color (default: `.coralRed`)
- `fillColor: Color` - Background color (default: dark red)

**Example:**
```swift
// Hexagonal lift in a box
Rectangle()
    .stroke(Color.coralRed, lineWidth: 2 / zoomScale)
    .frame(width: 335, height: 335)
    .position(x: 168, y: 1670)

MapHexagonalLift(
    label: "CHOT LABS\nACCESS LIFT",
    direction: .down,
    size: 262,
    zoomScale: zoomScale
)
.position(x: 169, y: 1670)
```

---

## Migration Guide

### Step 1: Review Refactored Examples
Look at the refactored versions:
- `SurfaceAccessMapView_Refactored.swift`
- `SurfaceMapView_Refactored.swift`

### Step 2: Replace Old Components

**Old Code (SurfaceAccessMapView):**
```swift
RoomBox(
    label: "SECURITY\nGATE",
    width: 198,
    height: 196,
    zoomScale: zoomScale
)
.position(x: 496, y: 600)
```

**New Code:**
```swift
MapRoomBox(
    label: "SECURITY\nGATE",
    width: 198,
    height: 196,
    zoomScale: zoomScale
)
.position(x: 496, y: 600)
```

**Old Code (Pathway):**
```swift
PathwayView(
    startY: 698,
    endY: 1095,
    x: 496,
    doorTop: true,
    doorBottom: true,
    zoomScale: zoomScale
)
```

**New Code:**
```swift
MapPathway.vertical(
    startY: 698,
    endY: 1095,
    x: 496,
    doorTop: true,
    doorBottom: true,
    zoomScale: zoomScale
)
```

### Step 3: Delete Old Component Definitions

Once you've replaced all usages, delete these old structs from your map view files:
- `RoomBox`
- `SurfaceRoomBox`
- `PathwayView`
- `DoorIconView`
- `SurfaceDoorIconView`
- `SurfaceAirLockIconView`

### Step 4: Replace Original Files

1. **Back up your current files** (they're in git, but just to be safe)
2. Replace `SurfaceAccessMapView.swift` with `SurfaceAccessMapView_Refactored.swift`
3. Replace `SurfaceMapView.swift` with `SurfaceMapView_Refactored.swift`
4. Delete the `_Refactored` suffix from the filenames

---

## Using Components for Other Maps

When creating your Labs and Maintenance maps, use these components:

```swift
struct LabsMapView: View {
    let zoomScale: CGFloat
    
    var body: some View {
        ZStack {
            // Rooms
            MapRoomBox(
                label: "RESEARCH LAB",
                width: 400,
                height: 300,
                zoomScale: zoomScale
            )
            .position(x: 500, y: 400)
            
            // Pathways with doors
            MapPathway.horizontal(
                startX: 300,
                endX: 700,
                y: 550,
                doorLeft: true,
                doorRight: true,
                zoomScale: zoomScale
            )
            
            // Lift
            MapLiftIcon(
                label: "ACCESS\nLIFT",
                direction: .both,
                zoomScale: zoomScale
            )
            .position(x: 500, y: 700)
        }
        .frame(
            width: Constants.Layout.floorPlanWidth,
            height: Constants.Layout.floorPlanHeight
        )
    }
}
```

---

## Benefits of This Refactoring

### 1. **Consistency**
All maps now use the same components with the same behavior and styling.

### 2. **Maintainability**
Need to change how doors look? Update one file (`MapDoorIcon.swift`) instead of multiple map views.

### 3. **Reusability**
Build your Labs and Maintenance maps much faster by reusing these components.

### 4. **Testability**
Each component has its own preview, making it easy to test and iterate.

### 5. **Flexibility**
Components accept parameters for customization while maintaining defaults for common cases.

### 6. **Zoom-Aware**
All components automatically handle zoom scaling - no need to duplicate this logic.

---

## Component Hierarchy

```
MapComponents/
├── MapRoomBox.swift          - Rectangular rooms with labels
├── MapDoorIcon.swift         - Door icons (standard, inverted, airlock)
├── MapPathway.swift          - Corridors with optional doors
├── MapLiftIcon.swift         - Elevator indicators with arrows
└── MapHexagonalLift.swift    - Special hexagonal lift displays
```

---

## Common Patterns

### Creating a Room with Entrance
```swift
// Main room
MapRoomBox(
    label: "HOTEL",
    width: 514,
    height: 716,
    zoomScale: zoomScale
)
.position(x: 2287, y: 1225)

// Entrance (no label)
MapRoomBox(
    label: "",
    width: 77,
    height: 143,
    zoomScale: zoomScale,
    showLabel: false
)
.position(x: 1992, y: 1511)

// Door at entrance
MapDoorIcon(zoomScale: zoomScale, style: .inverted)
    .position(x: 1953, y: 1511)
```

### Creating Connected Rooms
```swift
// Room A
MapRoomBox(label: "ROOM A", width: 200, height: 200, zoomScale: zoomScale)
    .position(x: 200, y: 200)

// Pathway connecting them
MapPathway.horizontal(
    startX: 300,
    endX: 500,
    y: 200,
    doorLeft: true,
    doorRight: true,
    zoomScale: zoomScale
)

// Room B
MapRoomBox(label: "ROOM B", width: 200, height: 200, zoomScale: zoomScale)
    .position(x: 600, y: 200)
```

---

## Next Steps

1. ✅ Review the new components and their usage
2. ✅ Test the refactored map views
3. ⬜ Replace old component definitions with new imports
4. ⬜ Create Labs map using these components
5. ⬜ Create Maintenance map using these components
6. ⬜ Consider creating additional specialized components as needed

---

## Notes

- All components follow the same naming convention: `Map[ComponentType]`
- All components are zoom-aware and scale appropriately
- All components use the Constants file for styling consistency
- Door icons automatically maintain minimum size for visibility
- Text automatically hides at very low zoom levels (< 0.35)

---

## Questions?

If you need to create a new type of map element that doesn't fit these components, follow the same pattern:
1. Create a new file in `MapComponents/`
2. Accept `zoomScale: CGFloat` as a parameter
3. Use Constants for sizing and styling
4. Add a preview for testing
5. Document usage in this guide
