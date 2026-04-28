import SwiftUI

struct ContentView: View {
    @StateObject private var store = OneRecordStore()

    var body: some View {
        NavigationStack {
            ZStack {
                Color.parchment
                    .ignoresSafeArea()

                if let record = store.latestRecord {
                    RecordResultView(
                        record: record,
                        isPlaying: store.isPlaying,
                        playAction: store.togglePlayback,
                        remakeAction: store.createPlaceholderRecord
                    )
                } else {
                    OneRecordHomeView(store: store)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Home") {
                        store.latestRecord = nil
                    }
                    .font(.custom("Hiragino Mincho ProN", size: 13))
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

