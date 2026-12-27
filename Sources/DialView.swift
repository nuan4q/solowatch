import SwiftUI

/// Первый экран = один взгляд: кольцо-уровень (крутится цифровой коронкой)
/// и одно главное действие. В Always-On остаётся только кольцо и число.
struct DialView: View {
    @Environment(\.isLuminanceReduced) private var dimmed

    @State private var level: Double = 42
    @State private var pulseCount = 0

    var body: some View {
        VStack(spacing: 8) {
            Gauge(value: level, in: 0...100) {
                Image(systemName: "waveform.path.ecg")
            } currentValueLabel: {
                Text("\(Int(level))")
                    .font(.title3.monospacedDigit())
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .tint(.green)
            .digitalCrownRotation(
                $level,
                from: 0,
                through: 100,
                by: 1,
                sensitivity: .high,
                isContinuous: false,
                isHapticFeedbackEnabled: true
            )
            .accessibilityLabel("Уровень")
            .accessibilityValue("\(Int(level)) процентов")

            if !dimmed {
                Button {
                    pulseCount += 1
                } label: {
                    Label("Пульс", systemImage: "hand.tap.fill")
                        .font(.body)
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                .handGestureShortcut(.primaryAction)
                .accessibilityHint("Короткий тактильный отклик")
            }
        }
        .sensoryFeedback(.success, trigger: pulseCount)
        .containerBackground(for: .navigation) {
            LinearGradient(
                colors: [Color(red: 0.05, green: 0.16, blue: 0.11), .black],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }
}
