import Foundation

@MainActor
final class MusicPlaybackService: ObservableObject {
    enum PlaybackState {
        case idle
        case playing
        case paused
    }

    @Published private(set) var state: PlaybackState = .idle

    func playPreview() {
        state = .playing
    }

    func pause() {
        state = .paused
    }
}

