import SwiftUI

struct FeedbackView: View {
    let symbol: String?
    let color: Color

    @State private var scale: CGFloat = 0.3
    @State private var opacity: Double = 1.0

    var body: some View {
        Group {
            if let symbol = symbol {
                Image(systemName: symbol)
                    .font(.system(size: 100, weight: .bold))
                    .foregroundStyle(color)
                    .shadow(color: color.opacity(0.9), radius: 20)
                    .scaleEffect(scale)
                    .opacity(opacity)
                    .onAppear {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.5)) {
                            scale = 1.2
                        }
                        withAnimation(.easeOut(duration: 1.5).delay(0.5)) {
                            opacity = 0.0
                        }
                    }
                    .onDisappear {
                        scale = 0.3
                        opacity = 1.0
                    }
            }
        }
    }
}
