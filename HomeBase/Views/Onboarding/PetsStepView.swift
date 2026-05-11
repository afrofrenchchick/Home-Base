import SwiftUI

struct PetsStepView: View {
    @Binding var selection: PetType

    private let options: [(PetType, String, String)] = [
        (.none,     "xmark",         "No pets"),
        (.dogs,     "pawprint",      "Dogs"),
        (.cats,     "pawprint.fill", "Cats"),
        (.multiple, "hare",          "Dogs & Cats"),
    ]

    var body: some View {
        VStack(spacing: 24) {
            Text("Do you have any pets?")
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
