import SwiftUI

struct BrowseView: View {
    let profiles: [UserProfile]
    let currentUserID: String
    let profileRepository: FirebaseProfileRepository
    let onSignOut: () -> Void

    @State private var selectedProfile: UserProfile?
    @State private var showProfileSetup = false

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(profiles) { profile in
                        ProfileCardView(profile: profile) {
                            selectedProfile = profile
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Nearby")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Sign Out", action: onSignOut)
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showProfileSetup = true
                    } label: {
                        Image(systemName: "person.crop.circle.badge.plus")
                    }
                    .accessibilityLabel("Edit profile setup")
                }
            }
            .sheet(item: $selectedProfile) { profile in
                AccountabilityBlockSheet(
                    profile: profile,
                    currentUserID: currentUserID,
                    profileRepository: profileRepository
                )
            }
            .sheet(isPresented: $showProfileSetup) {
                ProfileSetupView()
            }
        }
    }
}

#Preview {
    BrowseView(
        profiles: SampleProfiles.all,
        currentUserID: "preview-user",
        profileRepository: FirebaseProfileRepository(),
        onSignOut: {}
    )
}
