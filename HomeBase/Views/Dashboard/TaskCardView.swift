import SwiftUI

struct TaskCardView: View {
    let task: TaskDefinition
    let isCompleted: Bool
    let onComplete: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: task.category.systemImage)
                .font(.title3)
                .foregroundStyle(task.category.color)
                .frame(width: 36, height: 36)
                .background(task.category.color.opacity(0.12), in: Circle())

            VStack(alignment: .leading, spacing: 3) {
                Text(task.title)
                    .font(.subheadline.weight(.medium))
                    .strikethrough(isCompleted)
                Text(task.frequency.label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button {
                let generator = UIImpactFeedbackGenerator(style: .medium)
                generator.impactOccurred()
                onComplete()
            } label: {
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(isCompleted ? .tint : .secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
        .opacity(isCompleted ? 0.55 : 1)
    }
}

private extension TaskCategory {
    var systemImage: String {
        switch self {
        case .cleaning:     return "sparkles"
        case .lawnGarden:   return "leaf.fill"
        case .hvac:         return "thermometer.medium"
        case .plumbing:     return "drop.fill"
        case .safety:       return "checkmark.shield.fill"
        case .pestControl:  return "ant.fill"
        case .appliances:   return "refrigerator"
        case .exterior:     return "house.fill"
        case .pool:         return "water.waves"
        case .fireplace:    return "flame.fill"
        case .energy:       return "bolt.fill"
        case .seasonal:     return "snowflake"
        case .interior:     return "sofa"
        }
    }

    var color: Color {
        switch self {
        case .cleaning:     return .blue
        case .lawnGarden:   return .green
        case .hvac:         return .cyan
        case .plumbing:     return .teal
        case .safety:       return .red
        case .pestControl:  return .brown
        case .appliances:   return .purple
        case .exterior:     return .orange
        case .pool:         return .mint
        case .fireplace:    return .orange
        case .energy:       return .yellow
        case .seasonal:     return .indigo
        case .interior:     return .gray
        }
    }
}

private extension TaskFrequency {
    var label: String {
        switch self {
        case .weekly:    return "Weekly"
        case .biWeekly:  return "Every 2 weeks"
        case .monthly:   return "Monthly"
        case .quarterly: return "Quarterly"
        case .biannual:  return "Twice a year"
        case .annual:    return "Annual"
        case .seasonal:  return "Seasonal"
        }
    }
}
