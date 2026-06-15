import SwiftUI

struct ProfileCardView: View {
    let profile: UserProfile
    let onBlock: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 14) {
                avatar

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("\(profile.displayName), \(profile.age)")
                            .font(.title3.bold())

                        if profile.isPhotoVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundStyle(.blue)
                                .accessibilityLabel("Photo verified")
                        }
                    }

                    Text(profile.distanceText)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(profile.bio)
                        .font(.body)
                        .foregroundStyle(.primary)
                }

                Spacer()
            }

            HStack {
                Label(profile.visibilityLabel, systemImage: profile.hasProfilePhoto ? "eye" : "eye.slash")
                Spacer()
                Label("\(profile.accountabilityScore)", systemImage: "shield")
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(.secondary)

            Button(role: .destructive, action: onBlock) {
                Label("Block", systemImage: "hand.raised")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
        }
        .padding(16)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(.quaternary)
        }
    }

    private var avatar: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(profile.hasProfilePhoto ? Color.accentColor.opacity(0.22) : Color.gray.opacity(0.18))

            Image(systemName: profile.hasProfilePhoto ? "person.fill" : "person.fill.questionmark")
                .font(.system(size: 34, weight: .semibold))
                .foregroundStyle(profile.hasProfilePhoto ? Color.accentColor : Color.secondary)
        }
        .frame(width: 92, height: 112)
    }
}

#Preview {
    ProfileCardView(profile: SampleProfiles.all[0]) {}
        .padding()
}

