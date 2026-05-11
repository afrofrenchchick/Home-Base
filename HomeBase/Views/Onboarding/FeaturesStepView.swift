import SwiftUI

struct FeaturesStepView: View {
    @Binding var selection: Set<HomeFeature>

    private let allFeatures: [(HomeFeature, String, String)] = [
        (.pool,             "water.waves",        "Pool"),
        (.hotTub,           "bubbles.and.smoke",  "Hot Tub / Spa"),
        (.centralHVAC,      "thermometer.medium", "Central HVAC"),
        (.woodFireplace,    "flame",              "Wood Fireplace"),
        (.gasFireplace,     "flame.fill",         "Gas Fireplace"),
        (.garden,           "carrot",             "Garden"),
        (.septic,           "arrow.down.to.line", "Septic System"),
        (.wellWater,        "drop",               "Well Water"),
        (.solarPanels,      "sun.max.circle",     "Solar Panels"),
        (.evCharger,        "ev.charger",         "EV Charger"),
        (.irrigationSystem, "sprinkler.and.droplets", "Irrigation"),
        (.heatPump,         "arrow.up.arrow.down","Heat Pump"),
    ]

    var body: some View {
        VStack(spacing: 20) {
            Text("Any special features?")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            Text("Select all that apply")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 140))], spacing: 12) {
                ForEach(allFeatures, id: \.0) { (feature, icon, label) in
                    let selected = selection.contains(feature)
                    Button {
                        if selected { selection.remove(feature) }
                        else        { selection.insert(feature) }
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: icon)
                                .font(.title2)
                            Text(label)
                                .font(.caption)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(selected ? Color.accentColor.opacity(0.15) : Color.secondary.opacity(0.07))
                                .stroke(selected ? Color.accentColor : Color.clear, lineWidth: 2)
                        )
                        .foregroundStyle(selected ? .tint : .primary)
                    }
                    .buttonStyle(.plain)
                }
            }
            Spacer()
        }
        .padding()
    }
}
