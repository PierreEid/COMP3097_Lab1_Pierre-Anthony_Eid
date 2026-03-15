import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        ZStack {
            PsychedelicBackground()

            VStack(spacing: 30) {
                TimerBarView(timeRemaining: viewModel.timeRemaining)
                    .padding(.horizontal, 30)
                    .padding(.top, 20)

                Spacer()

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
                    .id(viewModel.currentNumber)
                    .transition(.scale.combined(with: .opacity))

                VStack(spacing: 20) {
                    Button(action: {
                        viewModel.checkAnswer(isPrime: true)
                    }) {
                        Text("Prime")
                            .font(.system(size: 32, weight: .semibold, design: .serif))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.0, green: 1.0, blue: 0.8),
                                        Color(red: 0.4, green: 1.0, blue: 0.6)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color(red: 0.0, green: 1.0, blue: 0.7).opacity(0.7), radius: 10)
                    }

                    Button(action: {
                        viewModel.checkAnswer(isPrime: false)
                    }) {
                        Text("non Prime")
                            .font(.system(size: 32, weight: .semibold, design: .serif))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [
                                        Color(red: 1.0, green: 0.4, blue: 0.7),
                                        Color(red: 1.0, green: 0.6, blue: 0.3)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color(red: 1.0, green: 0.4, blue: 0.5).opacity(0.7), radius: 10)
                    }
                }

                FeedbackView(symbol: viewModel.feedbackSymbol, color: viewModel.feedbackColor)
                    .frame(height: 120)

                Spacer()

                HStack(spacing: 30) {
                    VStack {
                        Text("Correct")
                            .font(.system(size: 12, weight: .medium, design: .monospaced))
                            .foregroundStyle(Color(red: 0.3, green: 1.0, blue: 0.6).opacity(0.8))
                        Text("\(viewModel.correctCount)")
                            .font(.system(size: 22, weight: .bold, design: .monospaced))
                            .foregroundStyle(Color(red: 0.3, green: 1.0, blue: 0.6))
                            .shadow(color: .green.opacity(0.6), radius: 5)
                    }
                    VStack {
                        Text("Wrong")
                            .font(.system(size: 12, weight: .medium, design: .monospaced))
                            .foregroundStyle(Color(red: 1.0, green: 0.4, blue: 0.5).opacity(0.8))
                        Text("\(viewModel.wrongCount)")
                            .font(.system(size: 22, weight: .bold, design: .monospaced))
                            .foregroundStyle(Color(red: 1.0, green: 0.4, blue: 0.5))
                            .shadow(color: .red.opacity(0.6), radius: 5)
                    }
                    VStack {
                        Text("Round")
                            .font(.system(size: 12, weight: .medium, design: .monospaced))
                            .foregroundStyle(Color(red: 0.7, green: 0.5, blue: 1.0).opacity(0.8))
                        Text("\(viewModel.totalAttempts)")
                            .font(.system(size: 22, weight: .bold, design: .monospaced))
                            .foregroundStyle(Color(red: 0.7, green: 0.5, blue: 1.0))
                            .shadow(color: .purple.opacity(0.6), radius: 5)
                    }
                }
                .padding(.bottom, 30)
            }
        }
        .alert("Results", isPresented: $viewModel.showResultDialog) {
            Button("Continue") {
                viewModel.dismissDialog()
            }
        } message: {
            Text("Correct: \(viewModel.correctCount)\nWrong: \(viewModel.wrongCount)\nTotal: \(viewModel.totalAttempts)")
        }
    }
}

#Preview {
    ContentView()
}
