//
//  ExampleUsage.swift
//  Bloom Map
//
//  Example of how to use TopBar and BottomBar together
//

import SwiftUI

struct ExampleMapView: View {
    @StateObject private var motionManager = MotionManager()
    @State private var currentFloor = Constants.Floors.labsNumber
    @State private var showIndex = false
    
    var body: some View {
        ZStack {
            // Your main content here
            Color.gray
                .ignoresSafeArea()
            
            // Top bar with level name
            TopBar(
                currentFloor: currentFloor,
                motionManager: motionManager
            )
            
            // Bottom bar with action buttons
            BottomBar(
                currentFloor: currentFloor,
                showIndex: showIndex,
                motionManager: motionManager,
                onSelectLevelPressed: {
                    showIndex.toggle()
                }
            )
        }
    }
}

#Preview {
    ExampleMapView()
        .preferredColorScheme(.dark)
}
