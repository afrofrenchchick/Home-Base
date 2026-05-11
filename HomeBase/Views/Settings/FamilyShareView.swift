import SwiftUI
import CloudKit

struct FamilyShareView: View {
    @State private var share: CKShare?
    @State private var isLoading = false
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "person.2.badge.gearshape")
                .font(.system(size: 56))
                .foregroundStyle(.tint)

            Text("Family Sharing")
                .font(.title2.bold())

            Text("Invite up to 5 family members to share tasks and completions across your household.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

            if let errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.caption)
            }

            Button("Invite Family Members") {
                Task { await createShare() }
            }
            .buttonStyle(.borderedProminent)
            .disabled(isLoading)

            if isLoading {
                ProgressView()
            }

            if let share {
                CloudSharingSheet(share: share, container: CKContainer.default())
                    .frame(height: 0)
            }
        }
        .padding()
        .navigationTitle("Family Sharing")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func createShare() async {
        isLoading = true
        defer { isLoading = false }
        let container = CKContainer.default()
        let zone = CKRecordZone(zoneName: "HomeBaseSharedZone")
        do {
            try await container.privateCloudDatabase.save(zone)
            let newShare = CKShare(recordZoneID: zone.zoneID)
            newShare[CKShare.SystemFieldKey.title] = "HomeBase Family" as CKRecordValue
            try await container.privateCloudDatabase.save(newShare)
            share = newShare
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
