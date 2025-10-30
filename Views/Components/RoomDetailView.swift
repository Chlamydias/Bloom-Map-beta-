//
//  RoomDetailView.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Room Detail View
struct RoomDetailView: View {
    let room: Room
    @Binding var isPresented: Bool
    let haptic: UIImpactFeedbackGenerator
    
    var body: some View {
        ZStack {
            // Semi-transparent background
            Color.black.opacity(0.7)
                .ignoresSafeArea()
                .onTapGesture {
                    haptic.impactOccurred()
                    withAnimation(.easeInOut(duration: 0.3)) {
                        isPresented = false
                    }
                }
            
            // Detail card
            VStack(alignment: .leading, spacing: 20) {
                // Header
                HStack {
                    TypewriterText(
                        room.name,
                        textJapanese: room.nameJapanese,
                        font: .system(
                            size: Constants.Typography.Hero.size,
                            weight: Constants.Typography.Hero.weight,
                            design: Constants.Typography.Hero.design
                        ),
                        color: .green,
                        speed: Constants.Typewriter.veryFastSpeed,
                        delay: 0,
                        showCursor: true,
                        cursorBlinkSpeed: Constants.Typewriter.cursorBlinkSpeed,
                        keepCursorAfterComplete: false
                    )
                    
                    Spacer()
                    
                    Button(action: {
                        haptic.impactOccurred()
                        withAnimation(.easeInOut(duration: 0.3)) {
                            isPresented = false
                        }
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title)
                            .foregroundColor(.green)
                    }
                }
                
                Rectangle()
                    .fill(Color.green)
                    .frame(height: 2)
                
                // Description
                TypewriterText(
                    room.description,
                    font: .system(
                        size: Constants.Typography.BodyLarge.size,
                        weight: Constants.Typography.BodyLarge.weight,
                        design: Constants.Typography.BodyLarge.design
                    ),
                    color: .green.opacity(Constants.Typography.Opacity.high),
                    speed: Constants.Typewriter.fastSpeed,
                    delay: 0.8,
                    showCursor: true,
                    cursorBlinkSpeed: Constants.Typewriter.cursorBlinkSpeed,
                    keepCursorAfterComplete: false
                )
                .lineSpacing(4)
                
                // Features
                VStack(alignment: .leading, spacing: 12) {
                    TypewriterText(
                        "FEATURES:",
                        font: .system(
                            size: Constants.Typography.Body.size,
                            weight: Constants.Typography.Body.weight,
                            design: Constants.Typography.Body.design
                        ),
                        color: .green,
                        speed: Constants.Typewriter.veryFastSpeed,
                        delay: 1.5,
                        showCursor: false
                    )
                    
                    ForEach(Array(room.features.enumerated()), id: \.offset) { index, feature in
                        HStack(spacing: 12) {
                            Text("▸")
                                .font(.system(
                                    size: Constants.Typography.Body.size,
                                    design: Constants.Typography.Body.design
                                ))
                                .foregroundColor(.green)
                            
                            TypewriterText(
                                feature,
                                font: .system(
                                    size: Constants.Typography.CaptionRegular.size,
                                    weight: Constants.Typography.CaptionRegular.weight,
                                    design: Constants.Typography.CaptionRegular.design
                                ),
                                color: .green.opacity(Constants.Typography.Opacity.medium),
                                speed: Constants.Typewriter.fastSpeed,
                                delay: 2.0 + Double(index) * 0.3,
                                showCursor: index == room.features.count - 1,
                                cursorBlinkSpeed: Constants.Typewriter.cursorBlinkSpeed,
                                keepCursorAfterComplete: true
                            )
                        }
                    }
                }
                
                Spacer()
            }
            .padding(30)
            .frame(maxWidth: 600, maxHeight: 500)
            .background(Color.crtBackground)
            .overlay(
                Rectangle()
                    .stroke(Color.green, lineWidth: 3)
            )
            .shadow(color: .green.opacity(0.5), radius: 20)
        }
    }
}
