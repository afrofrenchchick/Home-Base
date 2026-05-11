import SwiftUI

struct HomeTypeStepView: View {
    @Binding var selection: HomeType?

    private let options: [(HomeType, String, String)] = [
        (.singleFamily, "house",         "Single-Family Home"),
        (.townhouse,    "building.2",    "Townhouse"),
        (.condo,        "building",      "Condo"),
        (.apartment,    "building.2.fill","Apartment"),
        (.mobileHome,   "car.rear.and.tire.marks", "Mobile Home"),
    ]

    var body: some View {
        VStack(spacing: 24) {
            Text("What kind of home do you have?")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            ForEach(options, id: \.0) { (type, icon, label) in
                Button {
                    selection = type
                } label: {
                    HStack {
                        Image(systemName: icon)
                            .frame(width: 32)
                        Text(label)
                        Spacer()
                        if selection == type {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.tint)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(selection == type ? Color.accentColor : Color.secondary.opacity(0.3), lineWidth: 2)
                    )
                }
                .buttonStyle(.plain)
            }
            Spacer()
        }
        .padding()
    }
}
