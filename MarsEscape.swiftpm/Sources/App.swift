import SwiftUI

@main
struct SpaceSurvivalApp: App {
    @State private var gameState = GameState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(gameState)
                .preferredColorScheme(.dark)
                .statusBarHidden(true)
        }
    }
}
