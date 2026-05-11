import SwiftUI

struct YardStepView: View {
    @Binding var selection: YardSize

    private let options: [(YardSize, String, String)] = [
        (.none,   "xmark.circle",    "No yard"),
        (.small,  "circle.dotted",   "Small patio / balcony"),
        (.medium, "circle.dashed",   "Medium yard"),
        (.large,  "circle",          "Large yard"),
    ]

    var body: some View {
        VStack(spacing: 24) {
            Text("How much outdoor space do you have?")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            ForEach(options, id: \.0) { (size, icon, label) in
                Button {
                    selection = size
                } label: {
                    HStack {
                        Image(systemName: icon)
                            .frame(width: 32)
                        Text(label)
                        Spacer()
                        if selection == size {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.tint)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(selection == size ? Color.accentColor : Color.secondary.opacity(0.3), lineWidth: 2)
                    )
                }
                .buttonStyle(.plain)
            }
            Spacer()
        }
        .padding()
    }
}
