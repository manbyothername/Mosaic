# Mosaic

Native iOS MVP scaffold for a dating/social app focused on profile quality, optional verification, and block accountability.

## Current Scope

- SwiftUI iOS app shell.
- Firebase SDK package wiring for Auth, Firestore, and Storage.
- Firebase initialization through a SwiftUI app delegate.
- Mock onboarding and browse flow.
- Profile cards with photo and verification status.
- Block flow that always allows blocking, but records whether a predefined reason was selected.
- Firebase configuration file is still required from the Firebase console.
- No ID verification, payments, ads, or safety/legal workflow in this scaffold.

## Next Build Steps

1. Create a Firebase project and iOS app using bundle ID `com.mosaicconnect.mosaic`.
2. Download `GoogleService-Info.plist`.
3. Add `GoogleService-Info.plist` to the `Mosaic` app target in Xcode.
4. Enable Firebase Authentication, Cloud Firestore, and Cloud Storage in the Firebase console.
5. Replace the in-memory sample data with `FirebaseProfileRepository`.
6. Add real photo upload and optional liveness verification flow.

## Firebase Notes

The app checks for `GoogleService-Info.plist` before calling `FirebaseApp.configure(options:)`, so the project can still build before the Firebase console app exists. Once the plist is added to the app target, Firebase initializes on launch.

`GoogleService-Info.plist` is intentionally ignored by git. Keep your local copy at `Mosaic/GoogleService-Info.plist` and do not commit Firebase project config to the repository.
