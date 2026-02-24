import Foundation

struct SurvivalTask: Identifiable {
    let id = UUID()
    let index: Int
    let title: String
    let icon: String
    let description: String
    let timeLimit: TimeInterval
    let oxygenReward: Double
    let oxygenPenalty: Double
    let physicsTitle: String
    let physicsExplanation: String
    let failureLesson: String
    let targetValue: Double       // correct answer (0-1 range)
    let tolerance: Double         // how close you need to be
    let interactionLabel: String  // what the slider/dial controls
    let unitLabel: String
    var isCompleted: Bool = false
    var wasSuccessful: Bool = false
    
    static var allTasks: [SurvivalTask] {
        [
            SurvivalTask(
                index: 0,
                title: "Seal Hull Breach",
                icon: "shield.lefthalf.filled",
                description: "A micrometeorite has punctured the hull! Adjust the emergency sealant pressure to match the cabin pressure and seal the breach.",
                timeLimit: 45,
                oxygenReward: 20,
                oxygenPenalty: 15,
                physicsTitle: "Pressure & Vacuum",
                physicsExplanation: "In space, there's no atmospheric pressure. Your station maintains ~101.3 kPa (1 atm) inside. A hull breach creates a pressure differential — air rushes out toward the vacuum. The sealant must match internal pressure to form a proper bond. Boyle's Law (P₁V₁ = P₂V₂) governs how gas expands into vacuum.",
                failureLesson: "Without sealing the breach, cabin air escaped into the vacuum of space. Pressure dropped below survivable levels. Remember: space has zero pressure — even a small hole creates a deadly pressure differential.",
                targetValue: 0.68,
                tolerance: 0.12,
                interactionLabel: "Sealant Pressure",
                unitLabel: "kPa"
            ),
            SurvivalTask(
                index: 1,
                title: "Restore O₂ Supply",
                icon: "lungs.fill",
                description: "The oxygen generator is offline! Adjust the electrolysis voltage to split water (H₂O) into hydrogen and oxygen at the correct rate.",
                timeLimit: 40,
                oxygenReward: 30,
                oxygenPenalty: 10,
                physicsTitle: "Electrolysis & Gas Laws",
                physicsExplanation: "Space stations produce oxygen through electrolysis — passing electric current through water to split H₂O into H₂ and O₂. The voltage must be above 1.23V (thermodynamic minimum) but below levels that waste energy. Faraday's laws of electrolysis relate current to the amount of gas produced.",
                failureLesson: "The electrolysis system couldn't produce enough oxygen. At incorrect voltage, the water molecules don't split efficiently. Faraday's first law: mass of substance produced is proportional to current × time.",
                targetValue: 0.45,
                tolerance: 0.15,
                interactionLabel: "Electrolysis Voltage",
                unitLabel: "V"
            ),
            SurvivalTask(
                index: 2,
                title: "Align Solar Panels",
                icon: "sun.max.fill",
                description: "Solar panels are misaligned after the impact! Rotate them to the optimal angle toward the Sun to restore power.",
                timeLimit: 35,
                oxygenReward: 15,
                oxygenPenalty: 10,
                physicsTitle: "Photovoltaics & Energy",
                physicsExplanation: "Solar panels convert photons into electricity via the photovoltaic effect. Power output follows P = P_max × cos(θ), where θ is the angle of incidence. At 0° (perpendicular to sunlight), output is maximum. At 90° (parallel), output is zero. In orbit, precise alignment is critical for survival.",
                failureLesson: "With panels at the wrong angle, power generation dropped below minimum. Solar irradiance in Earth orbit is ~1,361 W/m². Cosine losses from misalignment can reduce this to nearly zero.",
                targetValue: 0.72,
                tolerance: 0.10,
                interactionLabel: "Panel Angle",
                unitLabel: "°"
            ),
            SurvivalTask(
                index: 3,
                title: "Send Distress Signal",
                icon: "antenna.radiowaves.left.and.right",
                description: "Tune the emergency radio to the international distress frequency to broadcast your SOS signal to Mission Control.",
                timeLimit: 30,
                oxygenReward: 10,
                oxygenPenalty: 10,
                physicsTitle: "EM Waves & Radio Frequency",
                physicsExplanation: "Radio signals are electromagnetic waves traveling at the speed of light (3×10⁸ m/s). The international distress frequency is 2182 kHz (maritime) or 121.5 MHz (aviation/space). Frequency (f) and wavelength (λ) are related by c = f × λ. Higher frequencies carry more data but attenuate faster.",
                failureLesson: "Your signal was broadcast on the wrong frequency — Mission Control never received it. Radio waves must match the receiver's tuned frequency. Signal strength follows the inverse-square law: doubling distance reduces power by 4×.",
                targetValue: 0.55,
                tolerance: 0.08,
                interactionLabel: "Radio Frequency",
                unitLabel: "MHz"
            ),
            SurvivalTask(
                index: 4,
                title: "Stabilize Orbit",
                icon: "arrow.triangle.2.circlepath",
                description: "The station is drifting! Fire the reaction thrusters at the right power to stabilize your orbital trajectory.",
                timeLimit: 50,
                oxygenReward: 25,
                oxygenPenalty: 20,
                physicsTitle: "Newton's Third Law & Orbital Mechanics",
                physicsExplanation: "Newton's Third Law: every action has an equal and opposite reaction. Thrusters expel gas backward, pushing the station forward. Orbital stability requires matching orbital velocity — in Low Earth Orbit, that's ~7.66 km/s. Too much thrust raises your orbit; too little, and you deorbit. The Tsiolkovsky rocket equation Δv = vₑ × ln(m₀/m₁) governs fuel efficiency.",
                failureLesson: "Incorrect thrust caused the station to enter an unstable orbit. Without matching orbital velocity, gravity pulls you back to Earth. Newton's law of universal gravitation: F = G(m₁m₂)/r² — the closer you get, the stronger the pull.",
                targetValue: 0.60,
                tolerance: 0.10,
                interactionLabel: "Thrust Power",
                unitLabel: "%"
            )
        ]
    }
}
