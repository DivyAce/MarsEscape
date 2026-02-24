import SceneKit
import UIKit

enum StationBuilder {
    
    /// Build the complete space station
    static func build() -> SCNNode {
        let station = SCNNode()
        station.name = "spaceStation"
        
        // === MAIN MODULE (central cylinder) ===
        let mainModule = createModule(
            radius: 0.8, length: 4.0,
            color: UIColor(red: 0.82, green: 0.82, blue: 0.85, alpha: 1.0),
            name: "mainModule"
        )
        mainModule.position = SCNVector3(0, 0, 0)
        mainModule.eulerAngles = SCNVector3(0, 0, Float.pi / 2)
        station.addChildNode(mainModule)
        
        // Window ports along main module
        for i in 0..<4 {
            let window = createWindow()
            let angle = Float(i) * Float.pi / 2
            window.position = SCNVector3(
                Float(i) * 0.8 - 1.2,
                sin(angle) * 0.82,
                cos(angle) * 0.82
            )
            station.addChildNode(window)
        }
        
        // === LAB MODULE (side cylinder) ===
        let labModule = createModule(
            radius: 0.6, length: 2.5,
            color: UIColor(red: 0.85, green: 0.85, blue: 0.82, alpha: 1.0),
            name: "labModule"
        )
        labModule.position = SCNVector3(0, 0, 2.5)
        station.addChildNode(labModule)
        
        // === CONNECTING NODES ===
        let connector1 = createConnector()
        connector1.position = SCNVector3(0, 0, 1.2)
        station.addChildNode(connector1)
        
        let connector2 = createConnector()
        connector2.position = SCNVector3(2.2, 0, 0)
        connector2.eulerAngles = SCNVector3(0, Float.pi / 2, 0)
        station.addChildNode(connector2)
        
        // === SOLAR PANEL ARRAYS ===
        let leftPanels = createSolarPanelArray()
        leftPanels.position = SCNVector3(-3.5, 0, 0)
        leftPanels.name = "solarPanelsLeft"
        station.addChildNode(leftPanels)
        
        let rightPanels = createSolarPanelArray()
        rightPanels.position = SCNVector3(3.5, 0, 0)
        rightPanels.eulerAngles = SCNVector3(0, Float.pi, 0)
        rightPanels.name = "solarPanelsRight"
        station.addChildNode(rightPanels)
        
        // === ANTENNA DISH ===
        let antenna = createAntenna()
        antenna.position = SCNVector3(2.3, 1.0, 0)
        station.addChildNode(antenna)
        
        // === THRUSTER NOZZLES ===
        for z in [-2.0, 2.0] as [Float] {
            let thruster = createThruster()
            thruster.position = SCNVector3(0, -0.7, z)
            station.addChildNode(thruster)
        }
        
        // === DOCKING PORT ===
        let dockingPort = createDockingPort()
        dockingPort.position = SCNVector3(-2.2, 0, 0)
        dockingPort.eulerAngles = SCNVector3(0, 0, Float.pi / 2)
        station.addChildNode(dockingPort)
        
        // === DAMAGE EFFECTS ===
        addDamageEffects(to: station)
        
        return station
    }
    
    // MARK: - Components
    
    private static func createModule(radius: CGFloat, length: CGFloat, color: UIColor, name: String) -> SCNNode {
        let node = SCNNode()
        node.name = name
        
        let cylinder = SCNCylinder(radius: radius, height: length)
        cylinder.radialSegmentCount = 36
        
        let mat = SCNMaterial()
        mat.diffuse.contents = color
        mat.metalness.contents = 0.6
        mat.roughness.contents = 0.35
        mat.normal.intensity = 0.3
        cylinder.materials = [mat]
        
        node.geometry = cylinder
        
        // End caps with slight golden tint (thermal insulation)
        for yDir in [-1.0, 1.0] as [Float] {
            let cap = SCNNode()
            let capGeo = SCNSphere(radius: radius * 0.95)
            capGeo.segmentCount = 24
            let capMat = SCNMaterial()
            capMat.diffuse.contents = UIColor(red: 0.85, green: 0.75, blue: 0.5, alpha: 1.0)
            capMat.metalness.contents = 0.7
            capMat.roughness.contents = 0.3
            capGeo.materials = [capMat]
            cap.geometry = capGeo
            cap.position = SCNVector3(0, yDir * Float(length / 2), 0)
            cap.scale = SCNVector3(1, 0.3, 1)
            node.addChildNode(cap)
        }
        
        return node
    }
    
    private static func createWindow() -> SCNNode {
        let node = SCNNode()
        let geo = SCNCylinder(radius: 0.08, height: 0.05)
        let mat = SCNMaterial()
        mat.diffuse.contents = UIColor(red: 0.3, green: 0.5, blue: 0.8, alpha: 0.7)
        mat.metalness.contents = 0.9
        mat.roughness.contents = 0.05
        mat.transparency = 0.7
        geo.materials = [mat]
        node.geometry = geo
        return node
    }
    
    private static func createConnector() -> SCNNode {
        let node = SCNNode()
        
        // Ring connector
        let torus = SCNTorus(ringRadius: 0.7, pipeRadius: 0.08)
        let mat = SCNMaterial()
        mat.diffuse.contents = UIColor(red: 0.7, green: 0.7, blue: 0.72, alpha: 1.0)
        mat.metalness.contents = 0.8
        mat.roughness.contents = 0.3
        torus.materials = [mat]
        node.geometry = torus
        
        return node
    }
    
    private static func createSolarPanelArray() -> SCNNode {
        let array = SCNNode()
        
        // Support truss
        let truss = SCNNode()
        let trussGeo = SCNCylinder(radius: 0.03, height: 3.5)
        let trussMat = SCNMaterial()
        trussMat.diffuse.contents = UIColor.darkGray
        trussMat.metalness.contents = 0.9
        trussGeo.materials = [trussMat]
        truss.geometry = trussGeo
        truss.eulerAngles = SCNVector3(0, 0, Float.pi / 2)
        array.addChildNode(truss)
        
        // Solar panels (4 panels in a row)
        for i in 0..<4 {
            let panel = SCNNode()
            let panelGeo = SCNBox(width: 0.8, height: 0.02, length: 1.6, chamferRadius: 0.005)
            
            let panelMat = SCNMaterial()
            panelMat.diffuse.contents = UIColor(red: 0.12, green: 0.15, blue: 0.4, alpha: 1.0)
            panelMat.metalness.contents = 0.5
            panelMat.roughness.contents = 0.2
            
            let backMat = SCNMaterial()
            backMat.diffuse.contents = UIColor(red: 0.6, green: 0.55, blue: 0.4, alpha: 1.0)
            backMat.metalness.contents = 0.3
            
            panelGeo.materials = [panelMat, backMat, panelMat, backMat, panelMat, panelMat]
            panel.geometry = panelGeo
            
            panel.position = SCNVector3(Float(i) * 0.85 - 1.3, 0, 0)
            array.addChildNode(panel)
            
            // Grid lines on panel
            for lineIdx in 0..<3 {
                let line = SCNNode()
                let lineGeo = SCNBox(width: 0.005, height: 0.025, length: 1.58, chamferRadius: 0)
                let lineMat = SCNMaterial()
                lineMat.diffuse.contents = UIColor(red: 0.2, green: 0.25, blue: 0.5, alpha: 1.0)
                lineGeo.materials = [lineMat]
                line.geometry = lineGeo
                line.position = SCNVector3(
                    Float(i) * 0.85 - 1.3 + Float(lineIdx) * 0.25 - 0.25,
                    0, 0
                )
                array.addChildNode(line)
            }
        }
        
        return array
    }
    
    private static func createAntenna() -> SCNNode {
        let antenna = SCNNode()
        antenna.name = "antenna"
        
        // Dish
        let dish = SCNNode()
        let dishGeo = SCNCone(topRadius: 0, bottomRadius: 0.4, height: 0.2)
        let dishMat = SCNMaterial()
        dishMat.diffuse.contents = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
        dishMat.metalness.contents = 0.8
        dishMat.roughness.contents = 0.2
        dishGeo.materials = [dishMat]
        dish.geometry = dishGeo
        dish.eulerAngles = SCNVector3(Float.pi, 0, 0)
        antenna.addChildNode(dish)
        
        // Mast
        let mast = SCNNode()
        let mastGeo = SCNCylinder(radius: 0.02, height: 0.6)
        let mastMat = SCNMaterial()
        mastMat.diffuse.contents = UIColor.gray
        mastMat.metalness.contents = 0.9
        mastGeo.materials = [mastMat]
        mast.geometry = mastGeo
        mast.position = SCNVector3(0, -0.4, 0)
        antenna.addChildNode(mast)
        
        return antenna
    }
    
    private static func createThruster() -> SCNNode {
        let thruster = SCNNode()
        let geo = SCNCone(topRadius: 0.05, bottomRadius: 0.12, height: 0.2)
        let mat = SCNMaterial()
        mat.diffuse.contents = UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1.0)
        mat.metalness.contents = 0.9
        mat.roughness.contents = 0.3
        geo.materials = [mat]
        thruster.geometry = geo
        return thruster
    }
    
    private static func createDockingPort() -> SCNNode {
        let port = SCNNode()
        
        // Outer ring
        let ring = SCNNode()
        let ringGeo = SCNTorus(ringRadius: 0.35, pipeRadius: 0.06)
        let ringMat = SCNMaterial()
        ringMat.diffuse.contents = UIColor(red: 0.7, green: 0.7, blue: 0.72, alpha: 1.0)
        ringMat.metalness.contents = 0.8
        ringGeo.materials = [ringMat]
        ring.geometry = ringGeo
        port.addChildNode(ring)
        
        // Docking mechanism
        let mechanism = SCNNode()
        let mechGeo = SCNCylinder(radius: 0.25, height: 0.3)
        let mechMat = SCNMaterial()
        mechMat.diffuse.contents = UIColor(red: 0.6, green: 0.6, blue: 0.62, alpha: 1.0)
        mechMat.metalness.contents = 0.7
        mechGeo.materials = [mechMat]
        mechanism.geometry = mechGeo
        port.addChildNode(mechanism)
        
        return port
    }
    
    private static func addDamageEffects(to station: SCNNode) {
        // Sparking particle system near main module
        let sparkNode = SCNNode()
        sparkNode.name = "damagePoint"
        sparkNode.position = SCNVector3(0.8, 0.7, 0.3)
        
        let sparks = SCNParticleSystem()
        sparks.particleSize = 0.02
        sparks.birthRate = 15
        sparks.particleLifeSpan = 0.4
        sparks.spreadingAngle = 30
        sparks.emissionDuration = 0.2
        sparks.idleDuration = 0.8
        sparks.particleColor = UIColor.orange
        sparks.particleColorVariation = SCNVector4(0.1, 0.2, 0, 0)
        sparks.emitterShape = SCNSphere(radius: 0.05)
        sparks.birthDirection = .random
        sparks.particleVelocity = 0.5
        sparkNode.addParticleSystem(sparks)
        
        station.addChildNode(sparkNode)
        
        // Debris floating nearby
        for i in 0..<5 {
            let debris = SCNNode()
            let debrisGeo = SCNBox(
                width: CGFloat.random(in: 0.03...0.08),
                height: CGFloat.random(in: 0.02...0.05),
                length: CGFloat.random(in: 0.03...0.1),
                chamferRadius: 0.005
            )
            let debrisMat = SCNMaterial()
            debrisMat.diffuse.contents = UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1.0)
            debrisMat.metalness.contents = 0.7
            debrisGeo.materials = [debrisMat]
            debris.geometry = debrisGeo
            
            let dist = Float.random(in: 2...4)
            let angle = Float(i) * Float.pi * 2 / 5
            debris.position = SCNVector3(
                cos(angle) * dist,
                Float.random(in: -1...1),
                sin(angle) * dist
            )
            
            // Slow rotation animation
            let rotate = SCNAction.rotateBy(
                x: CGFloat.random(in: -1...1),
                y: CGFloat.random(in: -1...1),
                z: CGFloat.random(in: -1...1),
                duration: TimeInterval.random(in: 3...8)
            )
            debris.runAction(.repeatForever(rotate))
            
            station.addChildNode(debris)
        }
    }
}
