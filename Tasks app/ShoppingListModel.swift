import Foundation
import SwiftData

@Model
class ShoppingList {
    var thing: String
    var memo: String
    var isCompleted: Bool
    init(thing: String, memo: String, isCompleted: Bool) {
        self.thing = thing
        self.memo = memo
        self.isCompleted = isCompleted
    }
}
