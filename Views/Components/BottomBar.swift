//
//  BottomBar.swift
//  Bloom Map
//
//  Bottom navigation bar with action buttons
//

import SwiftUI

// MARK: - Bottom Bar Component
struct BottomBar: View {
    let currentFloor: Int
    let showIndex: Bool
    let motionManager: MotionManager
    let onSelectLevelPressed: () -> Void
    
    // MARK: - Configurable Properties
    
    /// The width of the stroke border around the bar
    var strokeWidth: CGFloat = 4
    
    /// Vertical offset from the bottom edge (negative values move up, positive moves down)
    var verticalOffset: CGFloat = 0
    
    /// The corner radius to match the main view's corners
    /// Default value matches typical iPad display corner radius
    var cornerRadius: CGFloat = 39
    
    // MARK: - Private Properties
    
    private let haptic = UIImpactFeedbackGenerator(style: .medium)
    
    @State private var detectedCornerRadius: CGFloat?
    
    /// Get the actual display corner radius from the device screen
    private var displayCornerRadius: CGFloat {
        // Use detected corner radius if available, otherwise fallback to provided cornerRadius
        if let detected = detectedCornerRadius {
            return detected
        }
        
        // Try to get corner radius from the key window
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            // Access the private _cornerRadius property via KVC
            if let radius = window.value(forKey: "_" + "cornerRadius") as? CGFloat, radius > 0 {
                return radius
            }
        }
        
        // Fallback to the provided cornerRadius if unavailable
        return cornerRadius
    }
    
    /// Calculate the effective corner radius based on offset from the screen edge
    /// As the view moves away from the bottom edge, the radius should decrease to maintain
    /// the appearance of following the viewport's contour
    private var effectiveCornerRadius: CGFloat {
        // Use absolute value of vertical offset (negative offset moves up)
        let offsetDistance = abs(verticalOffset)
        
        // When at the bottom edge (offset = 0), use the actual display corner radius
        // As we move up (offset increases), decrease the radius proportionally
        // This maintains the visual contour with the screen edge
        let adjustedRadius = max(0, displayCornerRadius - offsetDistance)
        
        return adjustedRadius
    }
    
    var body: some View {
        GeometryReader { geometry in
            VStack {
                
                Spacer()
            
                ZStack {
                    // Content
                    HStack {
                        Spacer()
                        
                        // Center - Buttons
                        HStack {
                            // Select Level button
                            Button(action: {
                                haptic.impactOccurred()
                                onSelectLevelPressed()
                            }) {
                                if showIndex {
                                    HStack {
                                        Text("CLOSE")
                                            .font(.system(
                                                size: Constants.Typography.bodySize,
                                                weight: Constants.Typography.boldWeight,
                                                design: .monospaced
                                            ))
                                            .foregroundColor(.coralRed)
                                        
                                        Image(systemName: Constants.Assets.System.xmark)
                                            .font(.system(
                                                size: Constants.UI.closeIconSize,
                                                weight: Constants.Typography.boldWeight
                                            ))
                                            .foregroundColor(.coralRed)
                                    }
                                    .textCase(.uppercase)
                                    .frame(
                                        width: Constants.UI.buttonWidth,
                                        height: Constants.UI.buttonHeight
                                    )
                                    .background(Color.selectedBackground)
                                    .overlay(
                                        Rectangle()
                                            .stroke(Color.coralRed, lineWidth: Constants.UI.borderWidth)
                                    )
                                } else {
                                    Text("SELECT LEVEL")
                                        .font(.system(
                                            size: Constants.Typography.bodySize,
                                            weight: Constants.Typography.boldWeight,
                                            design: .monospaced
                                        ))
                                        .foregroundColor(.darkBorder)
                                        .textCase(.uppercase)
                                        .frame(
                                            width: Constants.UI.buttonWidth,
                                            height: Constants.UI.buttonHeight
                                        )
                                        .background(Color.coralRed)
                                        .overlay(
                                            Rectangle()
                                                .stroke(Color.darkBorder, lineWidth: Constants.UI.borderWidth)
                                        )
                                }
                            }
                        }
                        
                        Spacer()
                    }
                    .padding(24)

                }
                .background(Color.dark.opacity(1))
                .clipShape(
                    UnevenRoundedRectangle(
                        topLeadingRadius: 0,
                        bottomLeadingRadius: effectiveCornerRadius,
                        bottomTrailingRadius: effectiveCornerRadius,
                        topTrailingRadius: 0
                    )
                )
                .overlay(
                    UnevenRoundedRectangle(
                        topLeadingRadius: 0,
                        bottomLeadingRadius: effectiveCornerRadius,
                        bottomTrailingRadius: effectiveCornerRadius,
                        topTrailingRadius: 0
                    )
                    .stroke(Color.coralRed, lineWidth: strokeWidth)
                )
                .offset(y: verticalOffset)
                .chromaticAberration(
                    strength: Constants.CRTEffects.chromaticAberrationStrength,
                    pitch: motionManager.pitch,
                    roll: motionManager.roll
                )
                .padding(.leading, geometry.safeAreaInsets.leading + 16)
                .padding(.trailing, geometry.safeAreaInsets.trailing + 24)
                .padding(.bottom, geometry.safeAreaInsets.bottom + 16)
            }
            .ignoresSafeArea(.all, edges: .bottom)
        }
    }

}

// MARK: - Preview
#Preview {
    @Previewable @StateObject var motionManager = MotionManager()
    
    ZStack {
        Color.gray
            .ignoresSafeArea()
        
        BottomBar(
            currentFloor: Constants.Floors.labsNumber,
            showIndex: false,
            motionManager: motionManager,
            onSelectLevelPressed: {}
        )
    }
    .preferredColorScheme(.dark)
}
