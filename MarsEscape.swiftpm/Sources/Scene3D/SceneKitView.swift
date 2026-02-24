import SceneKit
import SwiftUI

struct SceneKitView: UIViewRepresentable {
    let scene: SCNScene
    
    func makeUIView(context: Context) -> SCNView {
        let scnView = SCNView()
        scnView.scene = scene
        scnView.backgroundColor = .black
        
        // Camera controls — pinch zoom, drag to orbit
        scnView.allowsCameraControl = true
        scnView.defaultCameraController.interactionMode = .orbitTurntable
        scnView.defaultCameraController.minimumVerticalAngle = -60
        scnView.defaultCameraController.maximumVerticalAngle = 60
        
        // Rendering
        scnView.antialiasingMode = .multisampling4X
        scnView.preferredFramesPerSecond = 60
        scnView.isJitteringEnabled = true
        
        // Show nothing extra
        scnView.showsStatistics = false
        
        return scnView
    }
    
    func updateUIView(_ uiView: SCNView, context: Context) {
        uiView.scene = scene
    }
}
