import Foundation
import SwiftUI

@MainActor
final class OneRecordStore: ObservableObject {
    @Published var latestRecord: OneRecordEntry?
    @Published var isPlaying = false

    private let playbackService = MusicPlaybackService()

    init() {
        latestRecord = OneRecordEntry(
            trackTitle: "夜に駆ける",
            artistName: "YOASOBI",
            comment: "復元後の土台として置いたプレースホルダーです。"
        )
    }

    func createPlaceholderRecord() {
        latestRecord = OneRecordEntry(
            trackTitle: "東京",
            artistName: "くるり",
            comment: "ここから元の体験を組み直せるよう、構造だけ先に戻しています。"
        )
        isPlaying = false
    }

    func togglePlayback() {
        isPlaying.toggle()
        if isPlaying {
            playbackService.playPreview()
        } else {
            playbackService.pause()
        }
    }
}

