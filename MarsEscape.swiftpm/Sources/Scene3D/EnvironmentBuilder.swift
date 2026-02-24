import SceneKit
import UIKit

enum EnvironmentBuilder {
    
    /// Build the space environment (stars, Earth, Sun, ambient)
    static func build() -> SCNNode {
        let env = SCNNode()
        env.name = "environment"
        
        // === STARFIELD ===
        let stars = createStarfield()
        env.addChildNode(stars)
        
        // === EARTH ===
        let earth = createEarth()
        earth.position = SCNVector3(30, -20, -50)
        env.addChildNode(earth)
        
        // === SUN LIGHT ===
        let sunLight = SCNNode()
        sunLight.name = "sunLight"
        let light = SCNLight()
        light.type = .directional
        light.color = UIColor(red: 1.0, green: 0.95, blue: 0.85, alpha: 1.0)
        light.intensity = 1200
        light.castsShadow = true
        light.shadowMode = .deferred
        light.shadowRadius = 3
        light.shadowSampleCount = 8
        light.shadowColor = UIColor.black.withAlphaComponent(0.6)
        sunLight.light = light
        sunLight.eulerAngles = SCNVector3(-Float.pi * 0.3, Float.pi * 0.2, 0)
        env.addChildNode(sunLight)
        
        // === AMBIENT LIGHT ===
        let ambientNode = SCNNode()
        let ambient = SCNLight()
        ambient.type = .ambient
        ambient.color = UIColor(red: 0.15, green: 0.18, blue: 0.25, alpha: 1.0)
        ambient.intensity = 300
        ambientNode.light = ambient
        env.addChildNode(ambientNode)
        
        // === SUN GLOBE (visible) ===
        let sunGlobe = SCNNode()
        let sunGeo = SCNSphere(radius: 3.0)
        let sunMat = SCNMaterial()
        sunMat.diffuse.contents = UIColor(red: 1.0, green: 0.9, blue: 0.6, alpha: 1.0)
        sunMat.emission.contents = UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1.0)
        sunMat.emission.intensity = 1.0
        sunMat.lightingModel = .constant
        sunGeo.materials = [sunMat]
        sunGlobe.geometry = sunGeo
        sunGlobe.position = SCNVector3(50, 30, -80)
        env.addChildNode(sunGlobe)
        
        return env
    }
    
    // MARK: - Stars
    
    private static func createStarfield() -> SCNNode {
        let starsNode = SCNNode()
        starsNode.name = "starfield"
        
        let particles = SCNParticleSystem()
        particles.particleSize = 0.08
        particles.birthRate = 0
        particles.particleLifeSpan = 1000
        particles.warmupDuration = 5
        particles.emitterShape = SCNSphere(radius: 150)
        particles.birthRate = 500
        particles.particleColor = UIColor.white
        particles.particleColorVariation = SCNVector4(0, 0, 0.2, 0)
        particles.particleVelocity = 0
        particles.isAffectedByGravity = false
        particles.isLightingEnabled = false
        
        starsNode.addParticleSystem(particles)
        return starsNode
    }
    
    // MARK: - Earth
    
    private static func createEarth() -> SCNNode {
        let earth = SCNNode()
        earth.name = "earth"
        
        // Main sphere
        let sphere = SCNSphere(radius: 12)
        sphere.segmentCount = 48
        
        let earthMat = SCNMaterial()
        // Color-based earth (no texture needed)
        earthMat.diffuse.contents = UIColor(red: 0.15, green: 0.3, blue: 0.6, alpha: 1.0)
        earthMat.specular.contents = UIColor.white.withAlphaComponent(0.3)
        earthMat.roughness.contents = 0.7
        sphere.materials = [earthMat]
        earth.geometry = sphere
        
        // Atmosphere glow
        let atmosphere = SCNNode()
        let atmoGeo = SCNSphere(radius: 12.3)
        atmoGeo.segmentCount = 36
        let atmoMat = SCNMaterial()
        atmoMat.diffuse.contents = UIColor(red: 0.4, green: 0.6, blue: 1.0, alpha: 0.15)
        atmoMat.lightingModel = .constant
        atmoMat.isDoubleSided = true
        atmoGeo.materials = [atmoMat]
        atmosphere.geometry = atmoGeo
        earth.addChildNode(atmosphere)
        
        // Cloud layer hints (white patches)
        let clouds = SCNNode()
        let cloudGeo = SCNSphere(radius: 12.15)
        cloudGeo.segmentCount = 36
        let cloudMat = SCNMaterial()
        cloudMat.diffuse.contents = UIColor.white.withAlphaComponent(0.2)
        cloudMat.lightingModel = .constant
        cloudMat.isDoubleSided = true
        cloudGeo.materials = [cloudMat]
        clouds.geometry = cloudGeo
        
        // Slow rotation
        let rotate = SCNAction.rotateBy(x: 0, y: CGFloat.pi * 2, z: 0, duration: 60)
        clouds.runAction(.repeatForever(rotate))
        earth.addChildNode(clouds)
        
        // Earth rotation
        let earthRotate = SCNAction.rotateBy(x: 0, y: CGFloat.pi * 2, z: 0, duration: 120)
        earth.runAction(.repeatForever(earthRotate))
        
        return earth
    }
}
