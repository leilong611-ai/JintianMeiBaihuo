import Foundation

struct Todo: Identifiable, Codable, Equatable {
    let id: UUID
    var text: String
    var completed: Bool
    var createdAt: Date
    var category: String?
    var reminderAt: Date?
    var completedAt: Date?
    var archivedAt: Date?

    func reminderTime(for selection: Date, calendar: Calendar = .current) -> Date {
        // The picker displays minutes. Preserve the full timestamp on a category-only edit.
        if let reminderAt, calendar.isDate(selection, equalTo: reminderAt, toGranularity: .minute) {
            return reminderAt
        }
        return calendar.dateInterval(of: .minute, for: selection)?.start ?? selection
    }

    func acceptsReminder(_ proposed: Date?, at now: Date) -> Bool {
        guard let proposed else { return true }
        return proposed == reminderAt || proposed > now
    }

    init(id: UUID = UUID(), text: String, completed: Bool = false, createdAt: Date = Date(), category: String? = nil, reminderAt: Date? = nil) {
        self.id = id
        self.text = text
        self.completed = completed
        self.createdAt = createdAt
        self.category = category
        self.reminderAt = reminderAt
    }
}
