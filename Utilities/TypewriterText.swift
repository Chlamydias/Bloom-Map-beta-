//
//  TypewriterText.swift
//  Bloom Map
//
//  Animated typewriter effect with Japanese-to-English transition
//

import SwiftUI

// MARK: - Typewriter Text View
struct TypewriterText: View {
    let text: String
    let textJapanese: String?
    let font: Font
    let color: Color
    let speed: Double
    let delay: Double
    let showCursor: Bool
    let cursorBlinkSpeed: Double
    let keepCursorAfterComplete: Bool
    
    @State private var displayedText: String = ""
    @State private var currentIndex: Int = 0
    @State private var isShowingJapanese: Bool = true
    @State private var currentText: String = ""
    @State private var hasTransitioned: Bool = false
    @State private var isTypingComplete: Bool = false
    @State private var cursorVisible: Bool = true
    @State private var cursorTimer: Timer?
    @State private var typingTimer: Timer?
    
    init(
        _ text: String,
        textJapanese: String? = nil,
        font: Font = .body,
        color: Color = .primary,
        speed: Double = Constants.Typewriter.defaultSpeed,
        delay: Double = 0,
        showCursor: Bool = true,
        cursorBlinkSpeed: Double = Constants.Typewriter.cursorBlinkSpeed,
        keepCursorAfterComplete: Bool = false
    ) {
        self.text = text
        self.textJapanese = textJapanese
        self.font = font
        self.color = color
        self.speed = speed
        self.delay = delay
        self.showCursor = showCursor
        self.cursorBlinkSpeed = cursorBlinkSpeed
        self.keepCursorAfterComplete = keepCursorAfterComplete
    }
    
    var body: some View {
        HStack(spacing: 0) {
            Text(displayedText)
                .font(font)
                .foregroundColor(color)
            
            if showCursor && (!isTypingComplete || keepCursorAfterComplete) {
                Text(cursorVisible ? "█" : " ")
                    .font(font)
                    .foregroundColor(color)
            }
        }
        .onAppear {
            startAnimation()
            if showCursor {
                startCursorBlink()
            }
        }
        .onDisappear {
            cleanupTimers()
        }
        .onChange(of: text) { _, _ in
            resetAnimation()
        }
    }
    
    /// Starts the typewriter animation
    private func startAnimation() {
        // Determine starting text (Japanese if available, otherwise English)
        if let japanese = textJapanese {
            currentText = japanese
            isShowingJapanese = true
        } else {
            currentText = text
            isShowingJapanese = false
        }
        
        hasTransitioned = false
        isTypingComplete = false
        
        // Apply initial delay before starting
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            startTyping()
        }
    }
    
    /// Resets the animation state
    private func resetAnimation() {
        cleanupTimers()
        displayedText = ""
        currentIndex = 0
        hasTransitioned = false
        isTypingComplete = false
        cursorVisible = true
        startAnimation()
    }
    
    /// Starts the cursor blink animation
    private func startCursorBlink() {
        cursorTimer = Timer.scheduledTimer(
            withTimeInterval: cursorBlinkSpeed,
            repeats: true
        ) { _ in
            withAnimation(.easeInOut(duration: Constants.Animation.fast)) {
                cursorVisible.toggle()
            }
        }
    }
    
    /// Main typing loop
    private func startTyping() {
        // Check if we should transition from Japanese to English at 75% point
        if isShowingJapanese && !hasTransitioned && textJapanese != nil {
            let transitionPoint = Int(Double(currentText.count) * Constants.Typewriter.transitionPoint)
            
            if currentIndex >= transitionPoint {
                // Switch to English
                displayedText = ""
                currentIndex = 0
                currentText = text
                isShowingJapanese = false
                hasTransitioned = true
            }
        }
        
        // Check if typing is complete
        guard currentIndex < currentText.count else {
            isTypingComplete = true
            return
        }
        
        // Safely get the next character
        guard let index = currentText.index(
            currentText.startIndex,
            offsetBy: currentIndex,
            limitedBy: currentText.index(before: currentText.endIndex)
        ) else {
            isTypingComplete = true
            return
        }
        
        displayedText.append(currentText[index])
        currentIndex += 1
        
        // Schedule next character
        DispatchQueue.main.asyncAfter(deadline: .now() + (1.0 / speed)) {
            startTyping()
        }
    }
    
    /// Cleans up timers to prevent memory leaks
    private func cleanupTimers() {
        cursorTimer?.invalidate()
        typingTimer?.invalidate()
        cursorTimer = nil
        typingTimer = nil
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 20) {
        TypewriterText(
            "CHOI LABS",
            textJapanese: "チョイ研究所",
            font: .system(size: 24, weight: .bold, design: .monospaced),
            color: .green
        )
        
        TypewriterText(
            "Loading system...",
            font: .system(size: 16, design: .monospaced),
            color: .white,
            speed: 30
        )
    }
    .padding()
    .background(Color.black)
}
