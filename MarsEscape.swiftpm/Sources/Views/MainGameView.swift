import SwiftUI
import SceneKit

struct MainGameView: View {
    @Environment(GameState.self) private var game
    @State private var scene: SCNScene = SpaceStationScene.createScene()
    
    var body: some View {
        ZStack {
            // 3D Scene (full screen, interactive)
            SceneKitView(scene: scene)
                .ignoresSafeArea()
            
            // HUD Overlay
            VStack {
                // Top bar
                HStack(alignment: .top) {
                    // Oxygen bar
                    OxygenBar()
                        .frame(width: 160)
                    
                    Spacer()
                    
                    // Task counter
                    GlassCard {
                        HStack(spacing: 6) {
                            Image(systemName: "checklist")
                                .font(.system(size: 12))
                                .foregroundStyle(.cyan)
                            Text("\(game.completedCount)/\(game.tasks.count)")
                                .font(.system(size: 14, weight: .bold, design: .monospaced))
                                .foregroundStyle(.white)
                        }
                    }
                    .accessibilityLabel("\(game.completedCount) of \(game.tasks.count) tasks completed")
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                
                Spacer()
                
                // Instruction text
                Text("Pinch to zoom • Drag to orbit")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.white.opacity(0.4))
                    .padding(.bottom, 4)
                
                // Task selection
                TaskListView()
                    .padding(.bottom, 20)
            }
        }
    }
}
