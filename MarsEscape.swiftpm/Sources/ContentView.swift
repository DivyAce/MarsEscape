import SwiftUI

struct ContentView: View {
    @Environment(GameState.self) private var game
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            switch game.phase {
            case .intro:
                IntroView()
                    .transition(.opacity)
            case .exploring:
                MainGameView()
                    .transition(.opacity)
            case .playingTask:
                TaskPlayView()
                    .transition(.move(edge: .trailing))
            case .ending:
                EndingView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.6), value: game.phase)
    }
}
