import SwiftUI

struct OwnershipStepView: View {
    @Binding var selection: Ownership?

    var body: some View {
        VStack(spacing: 24) {
            Text("Do you own or rent?")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            ForEach([Ownership.own, .rent], id: \.self) { option in
                Button {
                    selection = option
                } label: {
                    HStack {
                        Image(systemName: option == .own ? "key.horizontal" : "signature")
                            .frame(width: 32)
                        Text(option == .own ? "I own my home" : "I rent")
                        Spacer()
                        if selection == option {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.tint)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(selection == option ? Color.accentColor : Color.secondary.opacity(0.3), lineWidth: 2)
                    )
                }
                .buttonStyle(.plain)
            }
            Spacer()
        }
        .padding()
    }
}
