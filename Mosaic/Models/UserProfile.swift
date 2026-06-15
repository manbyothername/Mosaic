import Foundation

struct UserProfile: Identifiable, Equatable {
    let id: UUID
    var displayName: String
    var age: Int
    var distanceText: String
    var bio: String
    var hasProfilePhoto: Bool
    var isPhotoVerified: Bool
    var accountabilityScore: Int

    var visibilityLabel: String {
        if !hasProfilePhoto {
            return "Lower visibility"
        }

        if isPhotoVerified {
            return "Verified boost"
        }

        return "Standard visibility"
    }
}

