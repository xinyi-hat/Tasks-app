import SwiftUI
import SwiftData

@main
struct Tasks_appApp: App {
    var body: some Scene {
        WindowGroup {
                ContentView()
            }
        .modelContainer(for: [Todo.self, ShoppingList.self, Tasks.self])
        }
    }

