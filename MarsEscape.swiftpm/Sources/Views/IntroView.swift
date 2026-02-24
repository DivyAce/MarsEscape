import SwiftUI

struct IntroView: View {
    @Environment(GameState.self) private var game
    
    @State private var showTitle = false
    @State private var showSubtitle = false
    @State private var showScene = false
    @State private var showButton = false
    @State private var titleOffset: CGFloat = 30
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            // Background scene preview
            if showScene {
                SceneKitView(scene: SpaceStationScene.createScene())
                    .ignoresSafeArea()
                    .opacity(0.4)
                    .transition(.opacity)
            }
            
            // Content
            VStack(spacing: 0) {
                Spacer()
                
                if showTitle {
                    Text("ORBITAL")
                        .font(.system(size: 42, weight: .ultraLight, design: .rounded))
                        .foregroundStyle(.white)
                        .tracking(12)
                        .offset(y: titleOffset)
                        .transition(.opacity)
                    
                    Text("SURVIVAL")
                        .font(.system(size: 42, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.cyan, .blue],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .tracking(8)
                        .offset(y: titleOffset)
                        .transition(.opacity)
                }
                
                if showSubtitle {
                    VStack(spacing: 8) {
                        Text("Your space station is damaged.")
                            .font(.system(size: 16, weight: .light))
                            .foregroundStyle(.white.opacity(0.7))
                        
                        Text("Complete survival tasks. Learn real physics.")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundStyle(.cyan.opacity(0.6))
                    }
                    .padding(.top, 24)
                    .transition(.opacity)
                }
                
                Spacer()
                
                if showButton {
                    Button {
                        game.startExploring()
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 14))
                            Text("BEGIN MISSION")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .tracking(2)
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 36)
                        .padding(.vertical, 16)
                        .background {
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.cyan.opacity(0.5), Color.blue.opacity(0.5)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    Capsule()
                                        .strokeBorder(.white.opacity(0.2), lineWidth: 1)
                                )
                        }
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .accessibilityLabel("Begin mission")
                    .accessibilityHint("Start the space survival experience")
                }
                
                Spacer()
                    .frame(height: 60)
            }
        }
        .onAppear { runIntroAnimation() }
    }
    
    private func runIntroAnimation() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeOut(duration: 1.5)) {
                showScene = true
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            withAnimation(.easeOut(duration: 1.2)) {
                showTitle = true
                titleOffset = 0
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation(.easeIn(duration: 0.8)) {
                showSubtitle = true
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
            withAnimation(.spring(duration: 0.6)) {
                showButton = true
            }
        }
    }
}
