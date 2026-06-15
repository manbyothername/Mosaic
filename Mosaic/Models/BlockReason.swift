import Foundation

enum BlockReason: String, CaseIterable, Identifiable {
    case notCompatible = "Not compatible"
    case schedulingConflict = "Scheduling conflict"
    case lostInterest = "Lost interest"
    case inappropriateMessages = "Inappropriate messages"
    case noReasonSelected = "No reason selected"

    var id: String { rawValue }

    var isAccountableSelection: Bool {
        self != .noReasonSelected
    }
}

