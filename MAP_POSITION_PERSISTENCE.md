# Map Position Persistence

## Overview
The app now remembers your position in the map, including:
- **Current Floor Level** (Maintenance, Labs, Surface Access, Surface)
- **Zoom Level** (0.25x to 5.0x)
- **Pan Position** (X and Y coordinates)

## Implementation Details

### What Changed
1. **ContentView.swift**: 
   - Replaced `@State` with `@AppStorage` for `currentFloor`, `zoomScale`, and `contentOffset`
   - Split `contentOffset` into `contentOffsetX` and `contentOffsetY` (required for AppStorage)
   - Used `Double` for storage (AppStorage doesn't support CGFloat directly)
   - Created `Binding<CGFloat>` and `Binding<CGPoint>` computed properties that seamlessly convert between stored `Double` values and the `CGFloat`/`CGPoint` types used throughout the app

2. **ZoomableScrollView.swift**:
   - Updated initialization logic to properly detect first launch vs. restored state
   - Uses tolerance-based comparison (since Double/CGFloat conversions may have tiny differences)
   - Checks if values are within tolerance of initial defaults to determine first launch

### Storage Keys
The following UserDefaults keys are used:
- `"currentFloor"` - Integer (1-4)
- `"zoomScale"` - Double (0.25-5.0)
- `"contentOffsetX"` - Double
- `"contentOffsetY"` - Double

### Technical Notes
- `@AppStorage` requires types that conform to `RawRepresentable` or are primitive types like `Double`, `Int`, `String`, etc.
- `CGFloat` is not directly supported, so we use `Double` for storage
- `CGPoint` is not supported, so we store X and Y coordinates separately
- The app uses `Binding` wrappers to transparently convert between stored types and UI types

## How It Works
- When you navigate the map, zoom, or pan, your position is automatically saved
- When you close and reopen the app, it restores your exact position
- The first time you open the app (or after clearing data), it centers on the default position

## Resetting Saved Position

### Option 1: Delete and Reinstall the App
This clears all UserDefaults data.

### Option 2: Programmatically Reset
Add this code anywhere in your app (e.g., in a debug menu):

```swift
UserDefaults.standard.removeObject(forKey: "currentFloor")
UserDefaults.standard.removeObject(forKey: "zoomScale")
UserDefaults.standard.removeObject(forKey: "contentOffsetX")
UserDefaults.standard.removeObject(forKey: "contentOffsetY")
```

### Option 3: Reset to Defaults (alternative)
```swift
UserDefaults.standard.set(Constants.Floors.defaultFloor, forKey: "currentFloor")
UserDefaults.standard.set(Constants.Zoom.default, forKey: "zoomScale")
UserDefaults.standard.set(Constants.MapPosition.initialCenterX, forKey: "contentOffsetX")
UserDefaults.standard.set(Constants.MapPosition.initialCenterY, forKey: "contentOffsetY")
```

## Testing
1. Launch the app and navigate to a specific floor
2. Zoom in/out and pan to a different area
3. Force quit the app (swipe up in app switcher)
4. Relaunch the app - it should restore your exact position

## Notes
- The loading screen still appears briefly, but your position is restored after it finishes
- Position is saved immediately as you interact with the map (no need to manually save)
- Each user's position is stored independently on their device
