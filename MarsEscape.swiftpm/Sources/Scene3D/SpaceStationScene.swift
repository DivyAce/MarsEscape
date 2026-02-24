import SceneKit
import UIKit

enum SpaceStationScene {
    
    /// Build the complete 3D scene
    static func createScene() -> SCNScene {
        let scene = SCNScene()
        scene.background.contents = UIColor.black
        
        // Environment (stars, Earth, Sun, lights)
        let environment = EnvironmentBuilder.build()
        scene.rootNode.addChildNode(environment)
        
        // Space Station
        let station = StationBuilder.build()
        station.position = SCNVector3(0, 0, 0)
        scene.rootNode.addChildNode(station)
        
        // Astronaut (positioned near the station)
        let astronaut = AstronautBuilder.build()
        astronaut.position = SCNVector3(2.0, 0.5, 2.0)
        astronaut.eulerAngles = SCNVector3(0, -Float.pi * 0.3, 0)
        
        // Subtle floating animation
        let floatUp = SCNAction.moveBy(x: 0, y: 0.15, z: 0, duration: 2.5)
        floatUp.timingMode = .easeInEaseOut
        let floatDown = SCNAction.moveBy(x: 0, y: -0.15, z: 0, duration: 2.5)
        floatDown.timingMode = .easeInEaseOut
        astronaut.runAction(.repeatForever(.sequence([floatUp, floatDown])))
        
        // Slow rotation
        let slowRot = SCNAction.rotateBy(x: 0, y: 0.1, z: 0.02, duration: 4)
        let slowRotBack = SCNAction.rotateBy(x: 0, y: -0.1, z: -0.02, duration: 4)
        astronaut.runAction(.repeatForever(.sequence([slowRot, slowRotBack])))
        
        scene.rootNode.addChildNode(astronaut)
        
        // Camera
        let cameraNode = SCNNode()
        cameraNode.name = "mainCamera"
        let camera = SCNCamera()
        camera.fieldOfView = 55
        camera.zNear = 0.1
        camera.zFar = 500
        camera.wantsHDR = true
        camera.bloomIntensity = 0.3
        camera.bloomBlurRadius = 8
        camera.wantsExposureAdaptation = true
        camera.exposureAdaptationDarkeningSpeedFactor = 0.4
        camera.exposureAdaptationBrighteningSpeedFactor = 0.8
        cameraNode.camera = camera
        cameraNode.position = SCNVector3(5, 3, 8)
        cameraNode.look(at: SCNVector3(0, 0, 0))
        scene.rootNode.addChildNode(cameraNode)
        
        // Fog for depth
        scene.fogStartDistance = 80
        scene.fogEndDistance = 200
        scene.fogColor = UIColor.black
        
        return scene
    }
}
