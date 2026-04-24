import AVFoundation

@MainActor
final class AudioManager: ObservableObject {
    static let shared = AudioManager()

    @Published private(set) var isMuted: Bool = false

    private var musicPlayer: AVAudioPlayer?
    private var sfxPlayer: AVAudioPlayer?

    private init() {
        configureSession()
    }

    private func configureSession() {
        try? AVAudioSession.sharedInstance().setCategory(.ambient, options: .mixWithOthers)
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    func playMusic(named name: String, extension ext: String = "mp3") {
        guard !isMuted,
              let url = Bundle.main.url(forResource: name, withExtension: ext) else { return }
        musicPlayer?.stop()
        musicPlayer = try? AVAudioPlayer(contentsOf: url)
        musicPlayer?.numberOfLoops = -1
        musicPlayer?.volume = 0.4
        musicPlayer?.play()
    }

    func playSFX(named name: String, extension ext: String = "wav") {
        guard !isMuted,
              let url = Bundle.main.url(forResource: name, withExtension: ext) else { return }
        sfxPlayer = try? AVAudioPlayer(contentsOf: url)
        sfxPlayer?.volume = 0.8
        sfxPlayer?.play()
    }

    func toggleMute() {
        isMuted.toggle()
        if isMuted {
            musicPlayer?.pause()
        } else {
            musicPlayer?.play()
        }
    }
}
