import FirebaseAuth
import FirebaseFirestore
import FirebaseStorage
import Foundation

struct BlockEvent {
    let blockerID: String
    let blockedUserID: String
    let reason: BlockReason

    var isAccountable: Bool {
        reason.isAccountableSelection
    }
}

final class FirebaseProfileRepository {
    private var database: Firestore? {
        guard FirebaseBootstrap.isConfigured else { return nil }
        return Firestore.firestore()
    }

    private var storage: Storage? {
        guard FirebaseBootstrap.isConfigured else { return nil }
        return Storage.storage()
    }

    func saveProfile(_ profile: UserProfile, ownerID: String) async throws {
        guard let database else {
            throw FirebaseRepositoryError.notConfigured
        }

        try await database.collection("profiles").document(ownerID).setData([
            "displayName": profile.displayName,
            "age": profile.age,
            "distanceText": profile.distanceText,
            "bio": profile.bio,
            "hasProfilePhoto": profile.hasProfilePhoto,
            "isPhotoVerified": profile.isPhotoVerified,
            "accountabilityScore": profile.accountabilityScore,
            "updatedAt": FieldValue.serverTimestamp()
        ], merge: true)
    }

    func recordBlock(_ event: BlockEvent) async throws {
        guard let database else {
            throw FirebaseRepositoryError.notConfigured
        }

        let document = database.collection("blocks").document()
        try await document.setData([
            "blockerID": event.blockerID,
            "blockedUserID": event.blockedUserID,
            "reason": event.reason.rawValue,
            "isAccountable": event.isAccountable,
            "createdAt": FieldValue.serverTimestamp()
        ])
    }

    func profilePhotoUploadReference(ownerID: String, fileName: String) throws -> StorageReference {
        guard let storage else {
            throw FirebaseRepositoryError.notConfigured
        }

        return storage.reference().child("profilePhotos/\(ownerID)/\(fileName)")
    }
}

enum FirebaseRepositoryError: LocalizedError {
    case notConfigured

    var errorDescription: String? {
        switch self {
        case .notConfigured:
            return "Firebase is not configured. Add GoogleService-Info.plist to the app target."
        }
    }
}

