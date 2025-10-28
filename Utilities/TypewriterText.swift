import SwiftUI

// MARK: - Typewriter Text View
struct TypewriterText: View {
    let text: String
    let textJapanese: String? // Optional Japanese text
    let font: Font
    let color: Color
    let speed: Double // characters per second
    let delay: Double // delay before starting animation (in seconds)
    let showCursor: Bool // whether to show the block cursor
    let cursorBlinkSpeed: Double // cursor blink interval in seconds
    let keepCursorAfterComplete: Bool // keep cursor visible after typing completes
    
    @State private var displayedText: String = ""
    @State private var currentIndex: Int = 0
    @State private var isShowingJapanese: Bool = true
    @State private var currentText: String = ""
    @State private var hasTransitioned: Bool = false
    @State private var isTypingComplete: Bool = false
    @State private var cursorVisible: Bool = true
    
    init(_ text: String,
         textJapanese: String? = nil,
         font: Font = .body,
         color: Color = .primary,
         speed: Double = 20,
         delay: Double = 0,
         showCursor: Bool = true,
         cursorBlinkSpeed: Double = 0.5,
         keepCursorAfterComplete: Bool = false) {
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
            startCursorBlink()
        }
        .onChange(of: text) { oldValue, newValue in
            // Reset animation if text changes
            resetAnimation()
        }
    }
    
    private func startAnimation() {
        // If Japanese text exists, start with that, otherwise go straight to English
        if let japanese = textJapanese {
            currentText = japanese
            isShowingJapanese = true
        } else {
            currentText = text
            isShowingJapanese = false
        }
        
        hasTransitioned = false
        isTypingComplete = false
        
        // Apply initial delay
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            startTyping()
        }
    }
    
    private func resetAnimation() {
        displayedText = ""
        currentIndex = 0
        hasTransitioned = false
        isTypingComplete = false
        cursorVisible = true
        startAnimation()
    }
    
    private func startCursorBlink() {
        Timer.scheduledTimer(withTimeInterval: cursorBlinkSpeed, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 0.1)) {
                cursorVisible.toggle()
            }
        }
    }
    
    private func startTyping() {
        // Check if we should transition to English at 75% point
        if isShowingJapanese && !hasTransitioned && textJapanese != nil {
            let transitionPoint = Int(Double(currentText.count) * 0.75)
            
            if currentIndex >= transitionPoint {
                // Switch to English
                displayedText = ""
                currentIndex = 0
                currentText = text
                isShowingJapanese = false
                hasTransitioned = true
            }
        }
        
        // Continue typing current text
        guard currentIndex < currentText.count else {
            isTypingComplete = true
            return
        }
        
        let index = currentText.index(currentText.startIndex, offsetBy: currentIndex)
        displayedText.append(currentText[index])
        currentIndex += 1
        
        DispatchQueue.main.asyncAfter(deadline: .now() + (1.0 / speed)) {
            startTyping()
        }
    }
}
