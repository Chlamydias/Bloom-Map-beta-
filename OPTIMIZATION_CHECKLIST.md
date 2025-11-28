# Bloom Map Performance Optimization Checklist

## Context
This checklist tracks performance optimizations identified during code audit.
Each item includes the file location, problem description, and solution approach.

---

## P0 - Critical (High Impact)

### [x] 1. Reduce Motion Manager Update Rate
- **File:** `Managers/MotionManager.swift:30`
- **Problem:** 100Hz (0.01s) updates cause excessive SwiftUI re-renders
- **Solution:** Change `updateInterval` from `0.01` to `0.033` (30Hz)
- **Constants change:** `Constants.Motion.updateInterval` in `Utilities/Constants.swift:315`

### [x] 2. Consolidate Multiple TimelineViews
- **Files:**
  - `Views/ContentView.swift` (CRTScanlinesOverlay, IntenseChromaticAberrationModifier)
  - `Utilities/CRTDistortionLineOverlay.swift` (CRTDistortionLineOverlay, StaticTrail)
- **Problem:** 4 separate TimelineViews running simultaneously causing quadruple frame calculations
- **Solution:** Create a single shared animation coordinator that calculates all time-based values once per frame, pass values down to components

---

## P1 - High Priority (Medium-High Impact)

### [x] 3. Implement Lazy Floor Rendering
- **File:** `Views/ContentView.swift:165-178`
- **Problem:** All 4 floor layers rendered always, even when only 1-2 visible
- **Solution:** Only render `currentFloor` and adjacent floor (currentFloor + 1), skip others entirely using conditional `@ViewBuilder`

### [x] 4. Replace StaticTrail Canvas with Metal Shader
- **File:** `Utilities/CRTDistortionLineOverlay.swift:169-212`
- **Problem:** Nested loop draws ~45,000 rectangles every 50ms
- **Solution:** Create `staticNoise` Metal shader function in `Shaders/ChromaticAberration.metal`
- **New shader signature:**
  ```metal
  [[stitchable]] half4 staticNoise(
      float2 position,
      half4 color,
      float time,
      float intensity,
      float fadeProgress
  )
  ```
- **Then:** Replace `StaticTrail` Canvas with Rectangle + `.layerEffect(ShaderLibrary.staticNoise(...))`

---

## P2 - Medium Priority (Medium Impact)

### [x] 5. Remove Duplicate Content Render in IntenseChromaticAberrationModifier
- **File:** `Views/ContentView.swift:302-363`
- **Problem:** `content` rendered twice - once as base, once inside TimelineView
- **Solution:** Restructure modifier to only render content once with conditional effects applied

### [x] 6. Remove Debug Print Statements
- **File:** `Views/ContentView.swift:38`
- **Problem:** `print()` on every zoom change causes I/O overhead
- **Solution:** Remove or wrap in `#if DEBUG`

---

## P3 - Low Priority (Low Impact)

### [x] 7. Consolidate Parallax Switch Statements
- **File:** `Views/Components/FloorLayerView.swift:99-157`
- **Problem:** 4 separate switch statements for parallax values
- **Solution:** Create `ParallaxConfig` struct with all values, single lookup by floor number

### [x] 8. Cache textSize Calculation in SurfaceAccessMapView
- **File:** `Views/Components/SurfaceAccessMapView.swift:28, 78, 198`
- **Problem:** `Constants.MapStyling.roomTextSize(for:)` called multiple times per body
- **Solution:** Compute once at top of body, reuse variable

### [x] 9. Optimize ZoomableScrollView Layout
- **File:** `Utilities/ZoomableScrollView.swift:61-84`
- **Problem:** Double layout pass (setNeedsLayout + async update)
- **Solution:** Use coordinator flag to track initial setup, avoid redundant layout

### [x] 10. Prepare Haptic Feedback Generator
- **Files:** `Views/ContentView.swift:21`, `Views/Components/BottomBar.swift:18`
- **Problem:** Haptic generator not prepared before use
- **Solution:** Call `haptic.prepare()` in `onAppear` or before expected interaction

---

## Implementation Order
1. Start with P0 items (biggest impact, some are quick fixes)
2. Move to P1 items (shader work is more involved)
3. P2 and P3 can be done as time permits

---

## Progress Log
- [x] Started: 2025-11-27
- [x] P0 Complete: 2025-11-27
- [x] P1 Complete: 2025-11-27
- [x] P2 Complete: 2025-11-27
- [x] P3 Complete: 2025-11-27
- [x] All Complete: 2025-11-27

---

## Summary of Changes

### New Files Created
- `Managers/AnimationCoordinator.swift` - Centralized animation timing using CADisplayLink (60fps)

### Files Modified
- `Utilities/Constants.swift` - Added `Parallax.Config` struct, updated motion interval to 30Hz
- `Utilities/CRTDistortionLineOverlay.swift` - Refactored to use AnimationCoordinator, GPU shader for static
- `Utilities/ShaderEffects.swift` - Added `StaticNoiseEffect` modifier
- `Shaders/ChromaticAberration.metal` - Added `staticNoise` shader function
- `Views/ContentView.swift` - Integrated AnimationCoordinator, lazy floor rendering, haptic prep
- `Views/Components/FloorLayerView.swift` - Simplified with ParallaxConfig lookup
- `Views/Components/SurfaceAccessMapView.swift` - Cached textSize calculation
- `Utilities/ZoomableScrollView.swift` - Optimized to avoid redundant layout passes

### Performance Impact Summary
| Change | Before | After | Improvement |
|--------|--------|-------|-------------|
| Motion updates | 100Hz | 30Hz | 70% fewer updates |
| TimelineViews | 4 independent | 1 CADisplayLink | 4x fewer frame calcs |
| Floor rendering | 4 floors always | 2 max | 50% less rendering |
| Static noise | ~45K CPU rects | GPU shader | ~99% CPU reduction |
| Parallax lookups | 4 switch stmts | 1 lookup | Cleaner code |
