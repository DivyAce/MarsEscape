import SwiftUI
import UIKit

@Observable
final class AccessibilityHelper {
    var reduceMotion: Bool = UIAccessibility.isReduceMotionEnabled
    var voiceOverRunning: Bool = UIAccessibility.isVoiceOverRunning
    
    init() {
        NotificationCenter.default.addObserver(
            forName: UIAccessibility.reduceMotionStatusDidChangeNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            self?.reduceMotion = UIAccessibility.isReduceMotionEnabled
        }
        NotificationCenter.default.addObserver(
            forName: UIAccessibility.voiceOverStatusDidChangeNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            self?.voiceOverRunning = UIAccessibility.isVoiceOverRunning
        }
    }
}
