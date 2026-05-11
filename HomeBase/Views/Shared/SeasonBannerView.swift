import SwiftUI

struct SeasonBannerView: View {
    let season: Season

    var body: some View {
        HStack {
            Image(systemName: season.systemImage)
                .font(.title2)
            VStack(alignment: .leading, spacing: 2) {
                Text(season.displayName)
                    .font(.headline)
                Text("Here are your \(season.displayName.lowercased()) tasks")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding()
        .background(season.color.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }
}

private extension Season {
    var displayName: String {
        switch self {
        case .spring:    return "Spring"
        case .summer:    return "Summer"
        case .fall:      return "Fall"
        case .winter:    return "Winter"
        case .yearRound: return "Year-Round"
        }
    }

    var systemImage: String {
        switch self {
        case .spring:    return "leaf"
        case .summer:    return "sun.max"
        case .fall:      return "wind"
        case .winter:    return "snowflake"
        case .yearRound: return "calendar"
        }
    }

    var color: Color {
        switch self {
        case .spring:    return .green
        case .summer:    return .yellow
        case .fall:      return .orange
        case .winter:    return .blue
        case .yearRound: return .purple
        }
    }
}
