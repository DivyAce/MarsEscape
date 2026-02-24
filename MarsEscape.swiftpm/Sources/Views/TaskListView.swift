import SwiftUI

struct TaskListView: View {
    @Environment(GameState.self) private var game
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(Array(game.tasks.enumerated()), id: \.element.id) { index, task in
                    taskCard(task, index: index)
                }
            }
            .padding(.horizontal, 20)
        }
    }
    
    private func taskCard(_ task: SurvivalTask, index: Int) -> some View {
        Button {
            if !task.isCompleted {
                game.selectTask(index)
            }
        } label: {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(taskColor(task).opacity(0.15))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: task.icon)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(taskColor(task))
                }
                
                Text(task.title)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .frame(width: 80)
                
                if task.isCompleted {
                    HStack(spacing: 3) {
                        Image(systemName: task.wasSuccessful ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .font(.system(size: 9))
                        Text(task.wasSuccessful ? "Done" : "Failed")
                            .font(.system(size: 9, weight: .medium))
                    }
                    .foregroundStyle(task.wasSuccessful ? .green : .red)
                } else {
                    Text("\(Int(task.timeLimit))s")
                        .font(.system(size: 10, weight: .regular, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.4))
                }
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 8)
            .background {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(
                                task.isCompleted
                                    ? (task.wasSuccessful ? Color.green.opacity(0.3) : Color.red.opacity(0.3))
                                    : Color.white.opacity(0.1),
                                lineWidth: 1
                            )
                    )
            }
            .opacity(task.isCompleted ? 0.6 : 1.0)
        }
        .disabled(task.isCompleted)
        .accessibilityLabel(task.title)
        .accessibilityHint(task.isCompleted ? (task.wasSuccessful ? "Completed successfully" : "Failed") : "Tap to start this task. Time limit: \(Int(task.timeLimit)) seconds")
    }
    
    private func taskColor(_ task: SurvivalTask) -> Color {
        if task.isCompleted {
            return task.wasSuccessful ? .green : .red
        }
        let colors: [Color] = [.orange, .cyan, .yellow, .purple, .blue]
        return colors[task.index % colors.count]
    }
}
