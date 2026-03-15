import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        ZStack {
            PsychedelicBackground()

            VStack(spacing: 30) {
                Text("\(viewModel.currentNumber)")
                    .font(.system(size: 90, weight: .bold, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.white, Color(red: 1.0, green: 0.7, blue: 1.0)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .shadow(color: .purple.opacity(0.8), radius: 15)
            }
        }
    }
}

#Preview {
    ContentView()
}
