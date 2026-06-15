import SwiftUI

struct OnboardingView: View {
    let errorMessage: String?
    let onContinue: () async -> Void

    @State private var isSigningIn = false

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 28) {
                Spacer()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Mosaic")
                        .font(.largeTitle.bold())

                    Text("Meet people with clearer profiles, optional photo verification, and block accountability that still respects boundaries.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 14) {
                    Label("Photo profiles get normal visibility", systemImage: "person.crop.square")
                    Label("Verified profiles can earn a trust boost", systemImage: "checkmark.seal")
                    Label("Blocking is allowed, but accountability is recorded", systemImage: "hand.raised")
                }
                .font(.headline)

                Spacer()

                if let errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }

                Button {
                    Task {
                        isSigningIn = true
                        await onContinue()
                        isSigningIn = false
                    }
                } label: {
                    if isSigningIn {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                    } else {
                        Text("Start Development Sign-In")
                            .frame(maxWidth: .infinity)
                    }
                }
                .disabled(isSigningIn)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

                Text("Uses Firebase anonymous auth for now. Real phone or email sign-in can replace this once the core app loop works.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding(24)
        }
    }
}

#Preview {
    OnboardingView(errorMessage: nil) {}
}
