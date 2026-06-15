import FirebaseAuth
import Foundation

@MainActor
final class FirebaseAuthService: ObservableObject {
    @Published private(set) var currentUserID: String?
    @Published private(set) var errorMessage: String?

    init() {
        if FirebaseBootstrap.isConfigured {
            currentUserID = Auth.auth().currentUser?.uid
        }
    }

    func signInAnonymouslyForDevelopment() async {
        guard FirebaseBootstrap.isConfigured else {
            errorMessage = "Firebase is missing GoogleService-Info.plist."
            return
        }

        do {
            let result = try await Auth.auth().signInAnonymously()
            currentUserID = result.user.uid
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signOut() {
        do {
            try Auth.auth().signOut()
            currentUserID = nil
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
