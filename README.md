# 🚀 Mars Escape — Orbital Survival

> **A physics-based iOS survival game built in Swift Playgrounds.**  
> Your space station is damaged. Complete 5 real-science tasks before oxygen runs out.

<p align="center">
  <img src="https://img.shields.io/badge/platform-iOS%2017%2B-blue?logo=apple" alt="iOS 17+" />
  <img src="https://img.shields.io/badge/Swift-5.9-orange?logo=swift" alt="Swift 5.9" />
  <img src="https://img.shields.io/badge/Swift%20Playgrounds-4.x-purple?logo=xcode" alt="Swift Playgrounds" />
  <img src="https://img.shields.io/badge/framework-SwiftUI%20%7C%20SceneKit-green" alt="SwiftUI + SceneKit" />
  <img src="https://img.shields.io/badge/accessibility-VoiceOver%20%7C%20Reduce%20Motion-informational" alt="Accessibility" />
</p>

---

## 🎮 About

**Orbital Survival** drops you aboard a damaged space station in Low Earth Orbit. With oxygen leaking and systems failing, you must complete **5 real physics-based survival tasks** against the clock. Each task teaches a genuine scientific concept — pressure, electrolysis, photovoltaics, radio waves, and orbital mechanics.

If all tasks are completed: **you survive**.  
If oxygen hits zero: **game over**.

---

## ✨ Features

| Feature | Details |
|---|---|
| 🛸 **5 Survival Tasks** | Seal hull breach · Restore O₂ · Align solar panels · Send distress signal · Stabilize orbit |
| 🔭 **Real Physics** | Each task is grounded in an actual scientific law (Boyle's Law, Faraday's Law, Newton's 3rd Law, etc.) |
| 🧊 **3D SceneKit Scene** | Fully 3D space station environment rendered with SceneKit |
| ⏱️ **Timed Gameplay** | Global oxygen drain + per-task countdown timer create real tension |
| 📳 **Haptic Feedback** | Context-sensitive haptics for success, failure, and warnings |
| ♿ **Accessibility** | Full VoiceOver support + Reduce Motion mode |
| 🔁 **Replayable** | Restart from intro at any time |

---

## 🧠 The 5 Survival Tasks

### 1. 🛡️ Seal Hull Breach
A micrometeorite has punctured the hull. Set emergency sealant pressure to match cabin pressure.  
**Physics:** Pressure & Vacuum — Boyle's Law `P₁V₁ = P₂V₂`

### 2. 🫁 Restore O₂ Supply
The oxygen generator is offline. Dial in the correct electrolysis voltage to split H₂O.  
**Physics:** Electrolysis & Gas Laws — Faraday's First Law

### 3. ☀️ Align Solar Panels
Panels are misaligned after impact. Rotate them to the optimal angle toward the Sun.  
**Physics:** Photovoltaics — `P = P_max × cos(θ)`

### 4. 📡 Send Distress Signal
Tune the emergency radio to the international distress frequency.  
**Physics:** EM Waves — `c = f × λ`, Inverse-Square Law

### 5. 🌀 Stabilize Orbit
The station is drifting! Fire reaction thrusters at the correct thrust power.  
**Physics:** Newton's 3rd Law & Orbital Mechanics — Tsiolkovsky Rocket Equation `Δv = vₑ × ln(m₀/m₁)`

---

## 🏗️ Project Structure

```
MarsEscape.swiftpm/
├── Package.swift               # Swift Package manifest
└── Sources/
    ├── App.swift               # App entry point
    ├── ContentView.swift       # Root view / phase router
    ├── Models/
    │   ├── GameState.swift     # Observable game state & timer
    │   └── SurvivalTask.swift  # Task definitions with physics content
    ├── Views/
    │   ├── IntroView.swift     # Animated intro screen
    │   ├── MainGameView.swift  # Navigation hub / task list
    │   ├── TaskListView.swift  # All 5 task cards
    │   ├── TaskPlayView.swift  # Interactive task gameplay
    │   ├── EndingView.swift    # Survived / died ending screen
    │   └── Components/        # Reusable UI components
    ├── Scene3D/
    │   ├── SceneKitView.swift  # UIViewRepresentable SceneKit wrapper
    │   ├── SpaceStationScene.swift
    │   ├── StationBuilder.swift
    │   ├── EnvironmentBuilder.swift
    │   └── AstronautBuilder.swift
    ├── Haptics/
    │   └── HapticEngine.swift  # UIFeedbackGenerator wrapper
    └── Accessibility/
        └── AccessibilityHelper.swift  # VoiceOver & Reduce Motion observer
```

---

## 📋 Requirements

| Requirement | Version |
|---|---|
| Swift | 5.9+ |
| iOS | **17.0+** |
| IDE | Swift Playgrounds 4.x **or** Xcode 15+ |
| Devices | iPhone & iPad (Portrait + Landscape) |

---

## 🚀 Getting Started

### Open in Swift Playgrounds (Recommended)
1. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/MarsEscape.git
   ```
2. Open `MarsEscape.swiftpm` directly in **Swift Playgrounds** on iPad or Mac.
3. Hit **Run** ▶

### Open in Xcode
1. Clone the repository (see above).
2. Open `MarsEscape.swiftpm` in **Xcode 15 or later**.
3. Select an iOS 17+ simulator or connected device.
4. Run with `⌘R`.

---

## 🎯 Gameplay Mechanics

- **Oxygen Level**: Starts at 100%. Drains ~0.3%/sec passively. Completing tasks restores oxygen (success) or penalises it (failure/timeout).
- **Task Timer**: Each task has its own countdown. If time runs out, the task auto-fails.
- **Win Condition**: Complete all 5 tasks with oxygen > 0.
- **Lose Condition**: Oxygen reaches 0.

---

## 🛠️ Built With

- **SwiftUI** — Declarative UI with animations & transitions
- **SceneKit** — 3D space station scene
- **Swift Observation** (`@Observable`) — Modern state management (iOS 17)
- **UIKit Haptics** — `UIImpactFeedbackGenerator`, `UINotificationFeedbackGenerator`
- **UIAccessibility** — VoiceOver labels, hints, and motion sensitivity

---

## 👤 Author

**Anish Kumar & Divy**  
Built with ❤️ using Swift Playgrounds.

---

## 📄 License

This project is available under the [MIT License](LICENSE).
