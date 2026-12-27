import Foundation
import SwiftUI

/// Второй экран: три коротких строки о том, что приложению не нужен iPhone.
struct InfoView: View {
    private var osVersion: String {
        let version = ProcessInfo.processInfo.operatingSystemVersion
        return "\(version.majorVersion).\(version.minorVersion)"
    }

    var body: some View {
        List {
            Section("Это приложение") {
                row("Компаньон", "нет")
                row("Режим", "watch-only")
                row("iPhone", "не нужен")
            }

            Section("Система") {
                row("watchOS", osVersion)
            }
        }
        .containerBackground(for: .navigation) {
            LinearGradient(
                colors: [Color(red: 0.05, green: 0.16, blue: 0.11), .black],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }

    private func row(_ title: String, _ value: String) -> some View {
        HStack(spacing: 6) {
            Text(title)
            Spacer(minLength: 4)
            Text(value)
                .foregroundStyle(.secondary)
                .monospacedDigit()
                .lineLimit(1)
        }
        .accessibilityElement(children: .combine)
    }
}
