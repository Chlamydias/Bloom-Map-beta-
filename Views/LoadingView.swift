//
//  LoadingView.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//

import SwiftUI

// MARK: - Loading View
struct LoadingView: View {
    @State private var bootText: String = ""
    @State private var showCursor = true
    @State private var typewriterTimer: Timer?
    @State private var cursorTimer: Timer?
    
    private let bootMessages = [
        "INITIALIZING SYSTEM...",
        "LOADING MAP DATA...",
        "CALIBRATING SENSORS...",
        "READY"
    ]
    
    var body: some View {
        ZStack {
            Color.crtBackground
                .ignoresSafeArea()
            
            VStack(spacing: Constants.Layout.standardPadding) {
                // CRT monitor frame
                Image(systemName: Constants.Assets.System.display)
                    .font(.system(size: Constants.Loading.iconSize))
                    .foregroundColor(.crtGreen)
                    .shadow(
                        color: .crtGreen.opacity(Constants.Loading.iconShadowOpacity),
                        radius: Constants.Loading.iconShadowRadius
                    )
                
                // Boot text with cursor
                HStack(spacing: 0) {
                    Text(bootText)
                        .font(.system(
                            size: Constants.Typography.BodyLarge.size,
                            weight: Constants.Typography.BodyLarge.weight,
                            design: Constants.Typography.BodyLarge.design
                        ))
                        .foregroundColor(.crtGreen)
                    
                    if showCursor {
                        Text("█")
                            .font(.system(
                                size: Constants.Typography.BodyLarge.size,
                                weight: Constants.Typography.BodyLarge.weight,
                                design: Constants.Typography.BodyLarge.design
                            ))
                            .foregroundColor(.crtGreen)
                    }
                }
                .shadow(
                    color: .crtGreen.opacity(Constants.Loading.textShadowOpacity),
                    radius: Constants.Loading.textShadowRadius
                )
                .frame(height: Constants.Loading.textHeight)
            }
        }
        .onAppear {
            startBootSequence()
            startCursorBlink()
        }
        .onDisappear {
            // Clean up timers to prevent memory leaks
            typewriterTimer?.invalidate()
            cursorTimer?.invalidate()
            typewriterTimer = nil
            cursorTimer = nil
        }
    }
    
    /// Starts the boot sequence animation
    private func startBootSequence() {
        var currentMessage = 0
        var currentChar = 0
        
        typewriterTimer = Timer.scheduledTimer(
            withTimeInterval: Constants.Loading.typewriterDelay,
            repeats: true
        ) { [self] timer in
            guard currentMessage < bootMessages.count else {
                timer.invalidate()
                typewriterTimer = nil
                return
            }
            
            let message = bootMessages[currentMessage]
            
            if currentChar < message.count {
                let index = message.index(message.startIndex, offsetBy: currentChar)
                bootText.append(message[index])
                currentChar += 1
            } else {
                // Move to next message after a brief pause
                timer.invalidate()
                DispatchQueue.main.asyncAfter(deadline: .now() + Constants.Loading.messageDelay) {
                    currentMessage += 1
                    currentChar = 0
                    if currentMessage < bootMessages.count {
                        bootText = ""
                        startBootSequence()
                    }
                }
            }
        }
    }
    
    /// Starts the cursor blink animation
    private func startCursorBlink() {
        cursorTimer = Timer.scheduledTimer(
            withTimeInterval: Constants.Typewriter.cursorBlinkSpeed,
            repeats: true
        ) { _ in
            showCursor.toggle()
        }
    }
}

// MARK: - Preview
#Preview {
    LoadingView()
        .preferredColorScheme(.dark)
}
