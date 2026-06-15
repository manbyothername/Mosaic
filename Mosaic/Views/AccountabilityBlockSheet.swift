import SwiftUI

struct AccountabilityBlockSheet: View {
    @Environment(\.dismiss) private var dismiss

    let profile: UserProfile
    let currentUserID: String
    let profileRepository: FirebaseProfileRepository

    @State private var selectedReason: BlockReason = .noReasonSelected
    @State private var didConfirmBlock = false
    @State private var isRecordingBlock = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            Form {
                Section("Blocking \(profile.displayName)") {
                    Text("Blocking always works. Choosing a reason helps the app record whether the block followed the community accountability norm.")
                        .foregroundStyle(.secondary)
                }

                Section("Reason") {
                    Picker("Reason", selection: $selectedReason) {
                        ForEach(BlockReason.allCases) { reason in
                            Text(reason.rawValue).tag(reason)
                        }
                    }
                }

                Section("Recorded Signal") {
                    if selectedReason.isAccountableSelection {
                        Label("Accountable block reason selected", systemImage: "checkmark.circle")
                            .foregroundStyle(.green)
                    } else {
                        Label("Block without selected reason", systemImage: "exclamationmark.triangle")
                            .foregroundStyle(.orange)
                    }
                }

                if let errorMessage {
                    Section("Error") {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }

                Button(role: .destructive) {
                    Task {
                        await recordBlock()
                    }
                } label: {
                    if isRecordingBlock {
                        ProgressView()
                    } else {
                        Text("Confirm Block")
                    }
                }
                .disabled(isRecordingBlock)
            }
            .navigationTitle("Block")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .alert("Block Recorded", isPresented: $didConfirmBlock) {
                Button("Done") {
                    dismiss()
                }
            } message: {
                Text(selectedReason.isAccountableSelection ? "The selected reason was recorded." : "The block was recorded without a selected reason.")
            }
        }
    }

    private func recordBlock() async {
        isRecordingBlock = true
        errorMessage = nil

        do {
            try await profileRepository.recordBlock(
                BlockEvent(
                    blockerID: currentUserID,
                    blockedUserID: profile.id.uuidString,
                    reason: selectedReason
                )
            )
            didConfirmBlock = true
        } catch {
            errorMessage = error.localizedDescription
        }

        isRecordingBlock = false
    }
}

#Preview {
    AccountabilityBlockSheet(
        profile: SampleProfiles.all[0],
        currentUserID: "preview-user",
        profileRepository: FirebaseProfileRepository()
    )
}
