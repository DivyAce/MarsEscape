import SwiftUI

struct EndingView: View {
    @Environment(GameState.self) private var game
    
    @State private var showIcon = false
    @State private var showTitle = false
    @State private var showStats = false
    @State private var showRestart = false
    
    var survived: Bool { game.endResult == .survived }
    var successCount: Int { game.tasks.filter { $0.wasSuccessful }.count }
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: survived
                    ? [Color(red: 0.02, green: 0.05, blue: 0.15), Color(red: 0.05, green: 0.15, blue: 0.3)]
                    : [Color.black, Color(red: 0.15, green: 0.02, blue: 0.02)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Spacer()
                
                if showIcon {
                    ZStack {
                        Circle()
                            .fill(survived ? Color.green.opacity(0.1) : Color.red.opacity(0.1))
                            .frame(width: 100, height: 100)
                        
                        Image(systemName: survived ? "person.fill.checkmark" : "person.fill.xmark")
                            .font(.system(size: 44, weight: .thin))
                            .foregroundStyle(survived ? .green : .red)
                    }
                    .transition(.scale)
                }
                
                if showTitle {
                    VStack(spacing: 12) {
                        Text(survived ? "MISSION COMPLETE" : "MISSION FAILED")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundStyle(survived ? .green : .red)
                        
                        Text(survived
                             ? "Rescue team is on the way.\nYour physics knowledge saved your life."
                             : "Oxygen depleted.\nStudy the physics concepts and try again.")
                            .font(.system(size: 15, weight: .light))
                            .foregroundStyle(.white.opacity(0.7))
                            .multilineTextAlignment(.center)
                    }
                    .transition(.opacity)
                }
                
                if showStats {
                    // Performance stats
                    VStack(spacing: 16) {
                        HStack(spacing: 20) {
                            statCard(
                                icon: "checkmark.circle.fill",
                                value: "\(successCount)",
                                label: "Tasks Passed",
                                color: .green
                            )
                            statCard(
                                icon: "xmark.circle.fill",
                                value: "\(game.tasks.count - successCount)",
                                label: "Tasks Failed",
                                color: .red
                            )
                        }
                        
                        statCard(
                            icon: "lungs.fill",
                            value: "\(Int(game.oxygen))%",
                            label: "Final O₂",
                            color: .cyan
                        )
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    
                    // Physics summary
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 6) {
                            Image(systemName: "book.fill")
                                .font(.system(size: 12))
                                .foregroundStyle(.cyan)
                            Text("CONCEPTS LEARNED")
                                .font(.system(size: 12, weight: .bold, design: .monospaced))
                                .foregroundStyle(.cyan)
                        }
                        
                        ForEach(game.tasks.filter({ $0.isCompleted }), id: \.id) { task in
                            HStack(spacing: 8) {
                                Image(systemName: task.wasSuccessful ? "checkmark" : "xmark")
                                    .font(.system(size: 10))
                                    .foregroundStyle(task.wasSuccessful ? .green : .red)
                                Text(task.physicsTitle)
                                    .font(.system(size: 13, weight: .regular))
                                    .foregroundStyle(.white.opacity(0.7))
                            }
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.ultraThinMaterial)
                    }
                    .padding(.horizontal, 20)
                }
                
                Spacer()
                
                if showRestart {
                    Button {
                        game.restart()
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.counterclockwise")
                            Text("TRY AGAIN")
                                .tracking(2)
                        }
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(
                                    LinearGradient(
                                        colors: [.cyan.opacity(0.4), .blue.opacity(0.4)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .strokeBorder(.white.opacity(0.2), lineWidth: 1)
                                )
                        }
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 50)
                    .transition(.move(edge: .bottom))
                    .accessibilityLabel("Try again")
                }
            }
        }
        .onAppear { runAnimation() }
    }
    
    private func statCard(icon: String, value: String, label: String, color: Color) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 24, weight: .bold, design: .monospaced))
                .foregroundStyle(.white)
            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background {
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
        }
    }
    
    private func runAnimation() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.spring(duration: 0.6)) { showIcon = true }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            withAnimation(.easeIn(duration: 0.6)) { showTitle = true }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation(.easeIn(duration: 0.5)) { showStats = true }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
            withAnimation(.spring(duration: 0.4)) { showRestart = true }
        }
    }
}
