import SwiftUI

struct CameraCaptureFlowView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 28, style: .continuous)
            .fill(Color.espresso.opacity(0.08))
            .overlay {
                VStack(spacing: 12) {
                    Image(systemName: "camera")
                        .font(.system(size: 28, weight: .medium))
                        .foregroundStyle(Color.espresso)
                    Text("Camera Placeholder")
                        .font(.custom("Hiragino Mincho ProN", size: 18))
                        .foregroundStyle(Color.espresso)
                }
            }
            .frame(height: 240)
            .padding(.horizontal, 24)
    }
}

#Preview {
    CameraCaptureFlowView()
        .padding()
        .background(Color.parchment)
}

