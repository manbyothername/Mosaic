import SwiftUI

struct ContentView: View {
    @StateObject private var authService = FirebaseAuthService()
    private let profileRepository = FirebaseProfileRepository()

    var body: some View {
        Group {
            if let currentUserID = authService.currentUserID {
                BrowseView(
                    profiles: SampleProfiles.all,
                    currentUserID: currentUserID,
                    profileRepository: profileRepository,
                    onSignOut: authService.signOut
                )
            } else {
                OnboardingView(
                    errorMessage: authService.errorMessage,
                    onContinue: {
                        await authService.signInAnonymouslyForDevelopment()
                    }
                )
            }
        }
    }
}

#Preview {
    ContentView()
}
