//
//  RoomHotspot.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Room Hotspot Button
struct RoomHotspot: View {
    let room: Room
    let zoomScale: CGFloat
    let action: () -> Void
    let haptic: UIImpactFeedbackGenerator
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            haptic.impactOccurred()
            action()
        }) {
            Rectangle()
                .fill(Color.green.opacity(isPressed ? 0.3 : 0.15))
                .frame(width: room.width, height: room.height)
                .overlay(
                    Rectangle()
                        .stroke(Color.green, lineWidth: 4)
                )
                .overlay(
                    Group {
                        // Calculate responsive text size
                        let textSize = Constants.MapStyling.roomTextSize(for: zoomScale)
                        
                        if textSize > 0 {
                            Text(room.name)
                                .font(.system(
                                    size: textSize / zoomScale,
                                    weight: Constants.MapStyling.roomTextWeight,
                                    design: .monospaced
                                ))
                                .foregroundColor(.green)
                                .shadow(color: .green.opacity(0.8), radius: 8)
                                .multilineTextAlignment(.center)
                                .padding(20)
                        }
                    }
                )
        }
        .buttonStyle(PlainButtonStyle())
        .position(x: room.x + room.width / 2, y: room.y + room.height / 2)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    isPressed = true
                }
                .onEnded { _ in
                    isPressed = false
                }
        )
    }
}