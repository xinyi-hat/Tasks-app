import Foundation
import SwiftData

@Model
class Tasks {
    var taskTitle: String
    var taskNote: String
    var isCompleted: Bool
    init(taskTitle: String, taskNote: String, isCompleted: Bool) {
        self.taskTitle = taskTitle
        self.taskNote = taskNote
        self.isCompleted = isCompleted
    }
}
