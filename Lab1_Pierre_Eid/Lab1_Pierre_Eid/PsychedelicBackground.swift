import SwiftUI

struct PsychedelicBackground: View {
    @State private var animationPhase: CGFloat = 0.0

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.58, green: 0.0, blue: 0.83),
                    Color(red: 0.0, green: 0.0, blue: 0.5),
                    Color(red: 0.85, green: 0.0, blue: 0.55)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            ForEach(0..<6, id: \.self) { index in
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                psychedelicColor(for: index).opacity(0.4),
                                psychedelicColor(for: index).opacity(0.0)
                            ],
                            center: .center,
                            startRadius: 10,
                            endRadius: 180
                        )
                    )
                    .frame(width: 360, height: 360)
                    .offset(
                        x: cos(animationPhase + Double(index) * 1.05) * 120,
                        y: sin(animationPhase + Double(index) * 1.05) * 200
                    )
                    .blendMode(.screen)
            }
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.linear(duration: 8).repeatForever(autoreverses: false)) {
                animationPhase = .pi * 2
            }
        }
    }

    private func psychedelicColor(for index: Int) -> Color {
        let colors: [Color] = [
            Color(red: 1.0, green: 0.0, blue: 0.5),
            Color(red: 0.0, green: 1.0, blue: 0.8),
            Color(red: 1.0, green: 0.84, blue: 0.0),
            Color(red: 0.5, green: 0.0, blue: 1.0),
            Color(red: 0.0, green: 1.0, blue: 0.3),
            Color(red: 1.0, green: 0.4, blue: 0.0)
        ]
        return colors[index % colors.count]
    }
}
