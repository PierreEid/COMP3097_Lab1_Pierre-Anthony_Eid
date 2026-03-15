import Foundation
import SwiftUI

class GameViewModel: ObservableObject {
    @Published var currentNumber: Int = PrimeChecker.randomNumber()
    @Published var correctCount: Int = 0
    @Published var wrongCount: Int = 0
    @Published var totalAttempts: Int = 0
    @Published var feedbackSymbol: String? = nil
    @Published var feedbackColor: Color = .clear
    @Published var showResultDialog: Bool = false
    @Published var timeRemaining: Double = 5.0

    private var timer: Timer?

    init() {
        startTimer()
    }

    func startTimer() {
        timer?.invalidate()
        timeRemaining = 5.0
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.timeRemaining -= 0.1
                if self.timeRemaining <= 0 {
                    self.recordWrong()
                    self.nextRound()
                }
            }
        }
    }

    func checkAnswer(isPrime: Bool) {
        timer?.invalidate()
        let correct = PrimeChecker.isPrime(currentNumber)
        if isPrime == correct {
            recordCorrect()
        } else {
            recordWrong()
        }
        nextRound()
    }

    private func recordCorrect() {
        correctCount += 1
        totalAttempts += 1
        feedbackSymbol = "checkmark"
        feedbackColor = .green
    }

    private func recordWrong() {
        wrongCount += 1
        totalAttempts += 1
        feedbackSymbol = "xmark"
        feedbackColor = .red
    }

    private func nextRound() {
        if totalAttempts % 10 == 0 && totalAttempts > 0 {
            timer?.invalidate()
            showResultDialog = true
        } else {
            currentNumber = PrimeChecker.randomNumber()
            startTimer()
        }
    }

    func dismissDialog() {
        showResultDialog = false
        currentNumber = PrimeChecker.randomNumber()
        startTimer()
    }

    func resetFeedback() {
        feedbackSymbol = nil
        feedbackColor = .clear
    }
}
