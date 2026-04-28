import SwiftUI

struct OneRecordHomeView: View {
    @ObservedObject var store: OneRecordStore

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Text("OneRecord")
                    .font(.custom("Hiragino Mincho ProN", size: 30))
                    .foregroundStyle(Color.espresso)

                Text("Recovered Structure")
                    .font(.custom("Hiragino Mincho ProN", size: 14))
                    .foregroundStyle(Color.espresso.opacity(0.65))

                CameraCaptureFlowView()

                Button(action: store.createPlaceholderRecord) {
                    Text("仮の結果を作る")
                        .font(.custom("Hiragino Mincho ProN", size: 16))
                        .foregroundStyle(Color.ivory)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Color.espresso)
                        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                }
                .padding(.horizontal, 24)
            }
            .padding(.vertical, 40)
        }
    }
}

struct RecordResultView: View {
    let record: OneRecordEntry
    let isPlaying: Bool
    let playAction: () -> Void
    let remakeAction: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 18) {
                    Text(record.createdAt.formatted(date: .abbreviated, time: .omitted))
                        .font(.custom("Hiragino Mincho ProN", size: 12))
                        .foregroundStyle(Color.espresso.opacity(0.55))

                    RecordDiscView(isPlaying: isPlaying)

                    VStack(spacing: 10) {
                        Text(record.trackTitle)
                            .font(.custom("Hiragino Mincho ProN", size: 28))
                            .foregroundStyle(Color.espresso)
                            .multilineTextAlignment(.center)

                        Text(record.artistName)
                            .font(.custom("Hiragino Mincho ProN", size: 15))
                            .foregroundStyle(Color.copper)

                        Text(record.comment)
                            .font(.custom("Hiragino Mincho ProN", size: 14))
                            .foregroundStyle(Color.espresso.opacity(0.7))
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(28)
                .background(
                    RoundedRectangle(cornerRadius: 36, style: .continuous)
                        .fill(Color.ivory)
                        .shadow(color: Color.black.opacity(0.08), radius: 20, y: 10)
                )

                HStack(spacing: 16) {
                    ActionCard(
                        title: isPlaying ? "止める" : "再生",
                        systemImage: isPlaying ? "pause.fill" : "play.fill",
                        emphasized: true,
                        action: playAction
                    )

                    ActionCard(
                        title: "つくり直す",
                        systemImage: "arrow.clockwise",
                        emphasized: false,
                        action: remakeAction
                    )
                }
            }
            .padding(24)
            .frame(maxWidth: .infinity)
        }
    }
}

private struct RecordDiscView: View {
    let isPlaying: Bool

    var body: some View {
        Circle()
            .fill(
                RadialGradient(
                    colors: [
                        Color(red: 0.28, green: 0.22, blue: 0.18),
                        Color(red: 0.14, green: 0.10, blue: 0.09)
                    ],
                    center: .center,
                    startRadius: 12,
                    endRadius: 160
                )
            )
            .overlay {
                Circle()
                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                    .padding(18)
            }
            .overlay {
                Circle()
                    .fill(Color.caramel)
                    .frame(width: 104, height: 104)
                    .overlay {
                        Circle()
                            .fill(Color.espresso)
                            .frame(width: 18, height: 18)
                    }
            }
            .frame(width: 280, height: 280)
            .rotationEffect(.degrees(isPlaying ? 360 : 0))
            .animation(
                isPlaying ? .linear(duration: 3).repeatForever(autoreverses: false) : .default,
                value: isPlaying
            )
    }
}

private struct ActionCard: View {
    let title: String
    let systemImage: String
    let emphasized: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 16) {
                Image(systemName: systemImage)
                    .font(.system(size: 20, weight: .semibold))
                    .frame(width: 52, height: 52)
                    .background(
                        Circle()
                            .fill(emphasized ? Color.copper.opacity(0.25) : Color.espresso.opacity(0.08))
                    )

                Text(title)
                    .font(.custom("Hiragino Mincho ProN", size: 15))
            }
            .foregroundStyle(emphasized ? Color.ivory : Color.espresso)
            .frame(maxWidth: .infinity, minHeight: 132, alignment: .topLeading)
            .padding(22)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(emphasized ? Color.espresso : Color.ivory)
            )
        }
        .buttonStyle(.plain)
    }
}

extension Color {
    static let parchment = Color(red: 0.93, green: 0.88, blue: 0.80)
    static let ivory = Color(red: 0.98, green: 0.95, blue: 0.90)
    static let espresso = Color(red: 0.22, green: 0.16, blue: 0.12)
    static let copper = Color(red: 0.64, green: 0.45, blue: 0.30)
    static let caramel = Color(red: 0.82, green: 0.67, blue: 0.48)
}

#Preview {
    ContentView()
}

