import Foundation
import SwiftData

@Model
class Todo {
    var title: String
    var note: String
    var isCompleted: Bool
    init(title: String, note: String, isCompleted: Bool) {
        self.title = title
        self.note = note
        self.isCompleted = isCompleted
    }
}
