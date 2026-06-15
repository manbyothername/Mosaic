import SwiftUI

struct ProfileSetupView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var displayName = "Ozzy"
    @State private var hasProfilePhoto = true
    @State private var wantsVerification = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Profile") {
                    TextField("Display name", text: $displayName)

                    Toggle("I have a profile photo", isOn: $hasProfilePhoto)

                    Toggle("Start optional photo verification", isOn: $wantsVerification)
                }

                Section("Visibility Rule") {
                    Text(hasProfilePhoto ? "Profiles with photos can appear normally in nearby results." : "No-photo profiles are allowed, but should appear lower in nearby results.")
                        .foregroundStyle(.secondary)
                }

                Section("Verification") {
                    Text("The MVP will later use a camera prompt and liveness check. ID verification is intentionally out of scope.")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Profile Setup")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ProfileSetupView()
}

