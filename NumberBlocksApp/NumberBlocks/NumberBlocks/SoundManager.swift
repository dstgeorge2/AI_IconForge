import SwiftUI
import AVFoundation
#if canImport(UIKit)
import UIKit
#endif

/// Speaks numbers/words out loud and gives a little buzz.
/// Uses the built-in speech voice so there are no audio files to bundle.
final class SoundManager: ObservableObject {
    static let shared = SoundManager()

    private let synth = AVSpeechSynthesizer()

    private init() {
        #if canImport(UIKit)
        try? AVAudioSession.sharedInstance().setCategory(.playback, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
        #endif
    }

    /// Speak any phrase, cancelling whatever was being said before.
    func say(_ phrase: String) {
        synth.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: phrase)
        utterance.rate = 0.42          // slow and clear for little ears
        utterance.pitchMultiplier = 1.25
        utterance.volume = 1.0
        if let voice = AVSpeechSynthesisVoice(language: "en-US") {
            utterance.voice = voice
        }
        synth.speak(utterance)
    }

    func sayNumber(_ n: Int) {
        say("\(n)")
    }

    // MARK: - Haptics

    func tap() {
        #if canImport(UIKit)
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        #endif
    }

    func pop() {
        #if canImport(UIKit)
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        #endif
    }

    func celebrate() {
        #if canImport(UIKit)
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        #endif
    }
}
