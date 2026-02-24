import SceneKit
import UIKit

enum AstronautBuilder {
    
    /// Build a complete astronaut model
    static func build() -> SCNNode {
        let astronaut = SCNNode()
        astronaut.name = "astronaut"
        
        // === HELMET ===
        let helmet = SCNNode()
        let helmetGeo = SCNSphere(radius: 0.22)
        helmetGeo.segmentCount = 32
        let helmetMat = SCNMaterial()
        helmetMat.diffuse.contents = UIColor(red: 0.9, green: 0.9, blue: 0.92, alpha: 1.0)
        helmetMat.metalness.contents = 0.3
        helmetMat.roughness.contents = 0.2
        helmetGeo.materials = [helmetMat]
        helmet.geometry = helmetGeo
        helmet.position = SCNVector3(0, 1.55, 0)
        astronaut.addChildNode(helmet)
        
        // Visor (dark reflective front)
        let visor = SCNNode()
        let visorGeo = SCNSphere(radius: 0.18)
        visorGeo.segmentCount = 24
        let visorMat = SCNMaterial()
        visorMat.diffuse.contents = UIColor(red: 0.15, green: 0.2, blue: 0.35, alpha: 0.9)
        visorMat.metalness.contents = 0.9
        visorMat.roughness.contents = 0.1
        visorMat.transparency = 0.85
        visorGeo.materials = [visorMat]
        visor.geometry = visorGeo
        visor.position = SCNVector3(0, 0.0, 0.06)
        helmet.addChildNode(visor)
        
        // === TORSO ===
        let torso = SCNNode()
        let torsoGeo = SCNCapsule(capRadius: 0.2, height: 0.65)
        let torsoMat = SCNMaterial()
        torsoMat.diffuse.contents = UIColor(red: 0.92, green: 0.92, blue: 0.95, alpha: 1.0)
        torsoMat.roughness.contents = 0.6
        torsoMat.metalness.contents = 0.1
        torsoGeo.materials = [torsoMat]
        torso.geometry = torsoGeo
        torso.position = SCNVector3(0, 1.05, 0)
        astronaut.addChildNode(torso)
        
        // Chest panel (control unit)
        let chestPanel = SCNNode()
        let panelGeo = SCNBox(width: 0.18, height: 0.12, length: 0.04, chamferRadius: 0.01)
        let panelMat = SCNMaterial()
        panelMat.diffuse.contents = UIColor(red: 0.2, green: 0.2, blue: 0.25, alpha: 1.0)
        panelMat.metalness.contents = 0.7
        panelGeo.materials = [panelMat]
        chestPanel.geometry = panelGeo
        chestPanel.position = SCNVector3(0, 1.1, 0.2)
        astronaut.addChildNode(chestPanel)
        
        // === BACKPACK (Life Support) ===
        let backpack = SCNNode()
        let bpGeo = SCNBox(width: 0.3, height: 0.4, length: 0.15, chamferRadius: 0.03)
        let bpMat = SCNMaterial()
        bpMat.diffuse.contents = UIColor(red: 0.85, green: 0.85, blue: 0.88, alpha: 1.0)
        bpMat.roughness.contents = 0.5
        bpMat.metalness.contents = 0.3
        bpGeo.materials = [bpMat]
        backpack.geometry = bpGeo
        backpack.position = SCNVector3(0, 1.15, -0.25)
        astronaut.addChildNode(backpack)
        
        // Backpack detail tubes
        for dx in [-0.08, 0.08] as [Float] {
            let tube = SCNNode()
            let tubeGeo = SCNCylinder(radius: 0.02, height: 0.35)
            let tubeMat = SCNMaterial()
            tubeMat.diffuse.contents = UIColor.darkGray
            tubeMat.metalness.contents = 0.8
            tubeGeo.materials = [tubeMat]
            tube.geometry = tubeGeo
            tube.position = SCNVector3(dx, 1.2, -0.35)
            astronaut.addChildNode(tube)
        }
        
        // === ARMS ===
        // Right arm
        let rightUpperArm = createLimb(length: 0.28, radius: 0.07)
        rightUpperArm.position = SCNVector3(0.3, 1.15, 0)
        rightUpperArm.eulerAngles = SCNVector3(0, 0, -Float.pi * 0.15)
        astronaut.addChildNode(rightUpperArm)
        
        let rightForearm = createLimb(length: 0.25, radius: 0.06)
        rightForearm.position = SCNVector3(0.42, 0.88, 0.05)
        rightForearm.eulerAngles = SCNVector3(Float.pi * 0.2, 0, -Float.pi * 0.1)
        astronaut.addChildNode(rightForearm)
        
        // Right glove
        let rightGlove = createGlove()
        rightGlove.position = SCNVector3(0.48, 0.68, 0.12)
        astronaut.addChildNode(rightGlove)
        
        // Left arm
        let leftUpperArm = createLimb(length: 0.28, radius: 0.07)
        leftUpperArm.position = SCNVector3(-0.3, 1.15, 0)
        leftUpperArm.eulerAngles = SCNVector3(0, 0, Float.pi * 0.15)
        astronaut.addChildNode(leftUpperArm)
        
        let leftForearm = createLimb(length: 0.25, radius: 0.06)
        leftForearm.position = SCNVector3(-0.42, 0.88, 0.05)
        leftForearm.eulerAngles = SCNVector3(Float.pi * 0.2, 0, Float.pi * 0.1)
        astronaut.addChildNode(leftForearm)
        
        let leftGlove = createGlove()
        leftGlove.position = SCNVector3(-0.48, 0.68, 0.12)
        astronaut.addChildNode(leftGlove)
        
        // === LEGS ===
        // Right leg
        let rightThigh = createLimb(length: 0.3, radius: 0.09)
        rightThigh.position = SCNVector3(0.12, 0.55, 0)
        astronaut.addChildNode(rightThigh)
        
        let rightShin = createLimb(length: 0.28, radius: 0.08)
        rightShin.position = SCNVector3(0.12, 0.22, 0)
        astronaut.addChildNode(rightShin)
        
        let rightBoot = createBoot()
        rightBoot.position = SCNVector3(0.12, 0.04, 0.03)
        astronaut.addChildNode(rightBoot)
        
        // Left leg
        let leftThigh = createLimb(length: 0.3, radius: 0.09)
        leftThigh.position = SCNVector3(-0.12, 0.55, 0)
        astronaut.addChildNode(leftThigh)
        
        let leftShin = createLimb(length: 0.28, radius: 0.08)
        leftShin.position = SCNVector3(-0.12, 0.22, 0)
        astronaut.addChildNode(leftShin)
        
        let leftBoot = createBoot()
        leftBoot.position = SCNVector3(-0.12, 0.04, 0.03)
        astronaut.addChildNode(leftBoot)
        
        // === FLAG PATCH ===
        let patch = SCNNode()
        let patchGeo = SCNBox(width: 0.06, height: 0.04, length: 0.005, chamferRadius: 0.002)
        let patchMat = SCNMaterial()
        patchMat.diffuse.contents = UIColor(red: 0.1, green: 0.3, blue: 0.7, alpha: 1.0)
        patchGeo.materials = [patchMat]
        patch.geometry = patchGeo
        patch.position = SCNVector3(0.2, 1.18, 0.18)
        astronaut.addChildNode(patch)
        
        return astronaut
    }
    
    // MARK: - Helpers
    
    private static func createLimb(length: CGFloat, radius: CGFloat) -> SCNNode {
        let node = SCNNode()
        let geo = SCNCapsule(capRadius: radius, height: length)
        let mat = SCNMaterial()
        mat.diffuse.contents = UIColor(red: 0.9, green: 0.9, blue: 0.93, alpha: 1.0)
        mat.roughness.contents = 0.5
        mat.metalness.contents = 0.1
        geo.materials = [mat]
        node.geometry = geo
        return node
    }
    
    private static func createGlove() -> SCNNode {
        let node = SCNNode()
        let geo = SCNSphere(radius: 0.055)
        let mat = SCNMaterial()
        mat.diffuse.contents = UIColor(red: 0.75, green: 0.75, blue: 0.78, alpha: 1.0)
        mat.roughness.contents = 0.7
        geo.materials = [mat]
        node.geometry = geo
        return node
    }
    
    private static func createBoot() -> SCNNode {
        let node = SCNNode()
        let geo = SCNBox(width: 0.1, height: 0.08, length: 0.15, chamferRadius: 0.02)
        let mat = SCNMaterial()
        mat.diffuse.contents = UIColor(red: 0.3, green: 0.3, blue: 0.32, alpha: 1.0)
        mat.roughness.contents = 0.8
        mat.metalness.contents = 0.2
        geo.materials = [mat]
        node.geometry = geo
        return node
    }
}
