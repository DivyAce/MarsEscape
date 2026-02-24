import SwiftUI

struct TaskPlayView: View {
    @Environment(GameState.self) private var game
    @State private var showContent = false
    @State private var showResult = false
    @State private var resultSuccess = false
    @State private var hapticEngine = HapticEngine()
    
    var body: some View {
        ZStack {
            // Dimmed 3D background
            SceneKitView(scene: SpaceStationScene.createScene())
                .ignoresSafeArea()
                .opacity(0.25)
                .allowsHitTesting(false)
            
            Color.black.opacity(0.5).ignoresSafeArea()
            
            if let task = game.currentTask {
                if showResult {
                    resultView(task)
                        .transition(.scale.combined(with: .opacity))
                } else {
                    taskInteraction(task)
                        .transition(.scale.combined(with: .opacity))
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.4)) {
                showContent = true
            }
        }
    }
    
    // MARK: - Task Interaction
    
    private func taskInteraction(_ task: SurvivalTask) -> some View {
        VStack(spacing: 24) {
            // Header
            HStack {
                Button {
                    game.cancelTask()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white.opacity(0.6))
                        .padding(10)
                        .background(Circle().fill(.ultraThinMaterial))
                }
                .accessibilityLabel("Cancel task")
                
                Spacer()
                
                // Timer
                TimerRing(timeRemaining: game.taskTimeRemaining, totalTime: task.timeLimit)
                    .frame(width: 56, height: 56)
            }
            
            // Task title
            VStack(spacing: 8) {
                Image(systemName: task.icon)
                    .font(.system(size: 32, weight: .medium))
                    .foregroundStyle(.cyan)
                
                Text(task.title)
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                
                Text(task.description)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 320)
            }
            
            Spacer()
            
            // Interactive control
            VStack(spacing: 16) {
                Text(task.interactionLabel)
                    .font(.system(size: 13, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.cyan.opacity(0.8))
                
                // Value display
                Text(displayValue(task))
                    .font(.system(size: 36, weight: .bold, design: .monospaced))
                    .foregroundStyle(.white)
                    .contentTransition(.numericText())
                
                // Slider
                Slider(value: Bindable(game).taskValue, in: 0...1)
                    .tint(.cyan)
                    .padding(.horizontal, 20)
                    .accessibilityLabel(task.interactionLabel)
                    .accessibilityValue(displayValue(task))
                
                // Scale labels
                HStack {
                    Text("MIN")
                        .font(.system(size: 9, weight: .medium, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.3))
                    Spacer()
                    Text("MAX")
                        .font(.system(size: 9, weight: .medium, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.3))
                }
                .padding(.horizontal, 24)
            }
            .padding(24)
            .background {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .strokeBorder(.white.opacity(0.1), lineWidth: 1)
                    )
            }
            
            Spacer()
            
            // Submit button
            Button {
                submitTask(task)
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 16))
                    Text("CONFIRM")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .tracking(2)
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(
                            LinearGradient(
                                colors: [.cyan.opacity(0.6), .blue.opacity(0.6)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                }
            }
            .accessibilityLabel("Confirm answer")
        }
        .padding(24)
        .opacity(showContent ? 1 : 0)
    }
    
    // MARK: - Result
    
    private func resultView(_ task: SurvivalTask) -> some View {
        ScrollView {
            VStack(spacing: 24) {
                // Result icon
                ZStack {
                    Circle()
                        .fill(resultSuccess ? Color.green.opacity(0.15) : Color.red.opacity(0.15))
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: resultSuccess ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.system(size: 40))
                        .foregroundStyle(resultSuccess ? .green : .red)
                }
                .padding(.top, 30)
                
                Text(resultSuccess ? "TASK COMPLETE" : "TASK FAILED")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(resultSuccess ? .green : .red)
                
                // Physics lesson
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "atom")
                            .font(.system(size: 14))
                            .foregroundStyle(.cyan)
                        Text(task.physicsTitle)
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundStyle(.cyan)
                    }
                    
                    Text(resultSuccess ? task.physicsExplanation : task.failureLesson)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(.white.opacity(0.8))
                        .lineSpacing(4)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .strokeBorder(.cyan.opacity(0.2), lineWidth: 1)
                        )
                }
                
                // Oxygen effect
                HStack(spacing: 6) {
                    Image(systemName: resultSuccess ? "arrow.up.circle.fill" : "arrow.down.circle.fill")
                        .foregroundStyle(resultSuccess ? .green : .red)
                    Text(resultSuccess ? "+\(Int(task.oxygenReward))% O₂" : "-\(Int(task.oxygenPenalty))% O₂")
                        .font(.system(size: 15, weight: .semibold, design: .monospaced))
                        .foregroundStyle(resultSuccess ? .green : .red)
                }
                
                // Continue
                Button {
                    game.completeCurrentTask(success: resultSuccess)
                } label: {
                    Text("CONTINUE")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .tracking(2)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(.ultraThinMaterial)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .strokeBorder(.white.opacity(0.2), lineWidth: 1)
                                )
                        }
                }
                .accessibilityLabel("Continue to next task")
                .padding(.bottom, 30)
            }
            .padding(24)
        }
    }
    
    // MARK: - Helpers
    
    private func displayValue(_ task: SurvivalTask) -> String {
        let rawValue = game.taskValue
        switch task.index {
        case 0: return String(format: "%.0f kPa", rawValue * 150)     // Pressure: 0-150 kPa
        case 1: return String(format: "%.1f V", rawValue * 3.0)       // Voltage: 0-3V
        case 2: return String(format: "%.0f°", rawValue * 90)         // Angle: 0-90°
        case 3: return String(format: "%.1f MHz", rawValue * 200 + 50) // Freq: 50-250 MHz
        case 4: return String(format: "%.0f%%", rawValue * 100)       // Thrust: 0-100%
        default: return String(format: "%.1f", rawValue)
        }
    }
    
    private func submitTask(_ task: SurvivalTask) {
        let isCorrect = abs(game.taskValue - task.targetValue) <= task.tolerance
        resultSuccess = isCorrect
        hapticEngine.play(isCorrect ? .success : .failure)
        
        withAnimation(.spring(duration: 0.5)) {
            showResult = true
        }
    }
}
