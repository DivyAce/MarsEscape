import SwiftUI

struct TimerRing: View {
    let timeRemaining: TimeInterval
    let totalTime: TimeInterval
    
    private var fraction: Double {
        max(0, timeRemaining / totalTime)
    }
    
    private var ringColor: Color {
        if fraction > 0.5 { return .cyan }
        if fraction > 0.25 { return .yellow }
        return .red
    }
    
    var body: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(.white.opacity(0.1), lineWidth: 4)
            
            // Progress ring
            Circle()
                .trim(from: 0, to: fraction)
                .stroke(ringColor, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(color: ringColor.opacity(0.5), radius: 3)
            
            // Time text
            Text("\(Int(timeRemaining))")
                .font(.system(size: 16, weight: .bold, design: .monospaced))
                .foregroundStyle(.white)
                .contentTransition(.numericText())
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Time remaining")
        .accessibilityValue("\(Int(timeRemaining)) seconds")
    }
}
