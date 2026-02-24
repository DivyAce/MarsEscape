import Foundation

enum GamePhase: Equatable {
    case intro
    case exploring
    case playingTask
    case ending
}

enum EndResult {
    case survived
    case died
}

@Observable
final class GameState {
    var phase: GamePhase = .intro
    var oxygen: Double = 100.0 // percentage
    var totalTime: TimeInterval = 180 // 3 minutes total
    var elapsedTime: TimeInterval = 0
    var endResult: EndResult = .died
    
    // Tasks
    var tasks: [SurvivalTask] = SurvivalTask.allTasks
    var currentTaskIndex: Int? = nil
    var currentTask: SurvivalTask? {
        guard let idx = currentTaskIndex else { return nil }
        return tasks[idx]
    }
    var taskTimeRemaining: TimeInterval = 0
    var taskProgress: Double = 0
    var taskValue: Double = 0.5 // slider/dial value for current task
    
    // Timer
    private var timer: Timer?
    
    var oxygenFraction: Double { max(0, oxygen / 100.0) }
    var isAlive: Bool { oxygen > 0 }
    
    var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }
    
    // MARK: - Game Flow
    
    func startExploring() {
        phase = .exploring
        startOxygenDrain()
    }
    
    func selectTask(_ index: Int) {
        guard index < tasks.count, !tasks[index].isCompleted else { return }
        currentTaskIndex = index
        taskTimeRemaining = tasks[index].timeLimit
        taskProgress = 0
        taskValue = 0.5
        phase = .playingTask
    }
    
    func completeCurrentTask(success: Bool) {
        guard let idx = currentTaskIndex else { return }
        tasks[idx].isCompleted = true
        tasks[idx].wasSuccessful = success
        
        if success {
            oxygen = min(100, oxygen + tasks[idx].oxygenReward)
        } else {
            oxygen -= tasks[idx].oxygenPenalty
        }
        
        currentTaskIndex = nil
        
        // Check end conditions
        if oxygen <= 0 {
            triggerEnd(.died)
        } else if completedCount >= tasks.count {
            triggerEnd(.survived)
        } else {
            phase = .exploring
        }
    }
    
    func cancelTask() {
        currentTaskIndex = nil
        phase = .exploring
    }
    
    private func triggerEnd(_ result: EndResult) {
        endResult = result
        stopTimer()
        phase = .ending
    }
    
    func restart() {
        oxygen = 100
        elapsedTime = 0
        tasks = SurvivalTask.allTasks
        currentTaskIndex = nil
        taskProgress = 0
        taskValue = 0.5
        endResult = .died
        phase = .intro
    }
    
    // MARK: - Timer
    
    func startOxygenDrain() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.elapsedTime += 0.1
            // Slow oxygen drain (about 0.3% per second = ~5.5 min to deplete)
            self.oxygen -= 0.03
            
            if self.phase == .playingTask {
                self.taskTimeRemaining -= 0.1
                if self.taskTimeRemaining <= 0 {
                    self.completeCurrentTask(success: false)
                }
            }
            
            if self.oxygen <= 0 {
                self.oxygen = 0
                self.triggerEnd(.died)
            }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}
