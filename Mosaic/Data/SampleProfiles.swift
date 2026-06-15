import Foundation

enum SampleProfiles {
    static let all: [UserProfile] = [
        UserProfile(
            id: UUID(),
            displayName: "Marco",
            age: 29,
            distanceText: "2 mi away",
            bio: "Coffee, gym, and clean plans.",
            hasProfilePhoto: true,
            isPhotoVerified: true,
            accountabilityScore: 96
        ),
        UserProfile(
            id: UUID(),
            displayName: "Andre",
            age: 33,
            distanceText: "5 mi away",
            bio: "Usually free after work. Prefer direct communication.",
            hasProfilePhoto: true,
            isPhotoVerified: false,
            accountabilityScore: 88
        ),
        UserProfile(
            id: UUID(),
            displayName: "Private Profile",
            age: 27,
            distanceText: "8 mi away",
            bio: "Profile photo hidden until match.",
            hasProfilePhoto: false,
            isPhotoVerified: false,
            accountabilityScore: 71
        )
    ]
}

