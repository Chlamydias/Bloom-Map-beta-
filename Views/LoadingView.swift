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
    
    let bootMessages = [
        "INITIALIZING SYSTEM...",
        "LOADING MAP DATA...",
        "CALIBRATING SENSORS...",
        "READY"
    ]
    
    var body: some View {
        ZStack {
            Color.crtBackground
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // CRT monitor frame
                Image(systemName: "display")
                    .font(.system(size: 80))
                    .foregroundColor(.green)
                    .shadow(color: .green.opacity(0.8), radius: 20)
                
                // Boot text
                HStack(spacing: 0) {
                    Text(bootText)
                        .font(.system(size: 18, weight: .bold, design: .monospaced))
                        .foregroundColor(.green)
                    
                    if showCursor {
                        Text("█")
                            .font(.system(size: 18, weight: .bold, design: .monospaced))
                            .foregroundColor(.green)
                    }
                }
                .shadow(color: .green.opacity(0.6), radius: 8)
                .frame(height: 30)
            }
        }
        .onAppear {
            startBootSequence()
            startCursorBlink()
        }
    }
    
    private func startBootSequence() {
        var currentMessage = 0
        var currentChar = 0
        
        Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { timer in
            guard currentMessage < bootMessages.count else {
                timer.invalidate()
                return
            }
            
            let message = bootMessages[currentMessage]
            
            if currentChar < message.count {
                let index = message.index(message.startIndex, offsetBy: currentChar)
                bootText.append(message[index])
                currentChar += 1
            } else {
                // Move to next message after a brief pause
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    currentMessage += 1
                    currentChar = 0
                    if currentMessage < bootMessages.count {
                        bootText = ""
                    }
                }
                timer.invalidate()
                if currentMessage < bootMessages.count {
                    startBootSequence()
                }
            }
        }
    }
    
    private func startCursorBlink() {
        Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
            showCursor.toggle()
        }
    }
}
