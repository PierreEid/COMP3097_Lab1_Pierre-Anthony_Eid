import SwiftUI

struct TimerBarView: View {
    var timeRemaining: Double
    let totalTime: Double = 5.0
    @State private var pulseGlow: Bool = false

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white.opacity(0.15))
                    .frame(height: 14)

                RoundedRectangle(cornerRadius: 10)
                    .fill(timerGradient)
                    .frame(
                        width: max(0, geometry.size.width * CGFloat(timeRemaining / totalTime)),
                        height: 14
                    )
                    .shadow(color: timerColor.opacity(pulseGlow ? 1.0 : 0.4), radius: pulseGlow ? 12 : 4, x: 0, y: 0)
                    .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: pulseGlow)
            }
        }
        .frame(height: 14)
        .onAppear {
            pulseGlow = true
        }
    }

    private var timerColor: Color {
        let ratio = timeRemaining / totalTime
        if ratio > 0.5 {
            return Color(red: 0.0, green: 1.0, blue: 0.7)
        } else if ratio > 0.25 {
            return Color(red: 1.0, green: 0.84, blue: 0.0)
        } else {
            return Color(red: 1.0, green: 0.2, blue: 0.3)
        }
    }

    private var timerGradient: LinearGradient {
        LinearGradient(
            colors: [timerColor, timerColor.opacity(0.6)],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}
