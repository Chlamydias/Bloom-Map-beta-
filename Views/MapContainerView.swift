//
//  MapContainerView.swift
//  Bloom Map
//
//  Container view for the zoomable map with all floor layers
//

import SwiftUI

// MARK: - Map Container View
/// Contains the zoomable scroll view with all floor layers and parallax effects
struct MapContainerView: View {
    // MARK: - Required Bindings
    @Binding var currentFloor: Int
    @Binding var zoomScale: CGFloat
    @Binding var contentOffset: CGPoint
    
    // MARK: - Required Objects
    @ObservedObject var motionManager: MotionManager
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: 0)
            
            ZoomableScrollView(
                zoomScale: $zoomScale,
                contentOffset: $contentOffset,
                initialCenterX: Constants.MapPosition.initialCenterX,
                initialCenterY: Constants.MapPosition.initialCenterY
            ) {
                ZStack {
                    // Render all floor layers with parallax
                    ForEach([
                        Constants.Floors.maintenanceNumber,
                        Constants.Floors.labsNumber,
                        Constants.Floors.surfaceAccessNumber,
                        Constants.Floors.surfaceNumber
                    ], id: \.self) { floorNumber in
                        FloorLayerView(
                            floorNumber: floorNumber,
                            currentFloor: currentFloor,
                            motionManager: motionManager,
                            contentOffset: contentOffset,
                            zoomScale: zoomScale
                        )
                    }
                }
                .frame(
                    width: Constants.Layout.mapWidth,
                    height: Constants.Layout.mapHeight
                )
                .background(Color.clear) // Ensure full frame is established
                .compositingGroup() // Prevent premature culling
            }
        }
    }
}

// MARK: - Preview
#Preview {
    @Previewable @State var currentFloor = Constants.Floors.defaultFloor
    @Previewable @State var zoomScale: CGFloat = 1.0
    @Previewable @State var contentOffset: CGPoint = .zero
    @Previewable @StateObject var motionManager = MotionManager()
    
    ZStack {
        Color.crtBackground
            .ignoresSafeArea()
        
        MapContainerView(
            currentFloor: $currentFloor,
            zoomScale: $zoomScale,
            contentOffset: $contentOffset,
            motionManager: motionManager
        )
    }
    .preferredColorScheme(.dark)
}
