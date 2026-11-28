import SwiftUI
import SwiftData

struct TodorowView: View {
    let todos: Todo
    @State private var displayImage: Image? = Image(systemName: "square")
    @Environment(\.modelContext) private var modelContext
    @State private var isChecked: Bool = false
    
    var body: some View {
            Button {
                isChecked = true
                
                Task {
                    try? await Task.sleep(for: .seconds(0.5))
                    modelContext.delete(todos)
                }
            } label: {
                HStack {
                    Image(systemName: isChecked ? "checkmark.square" : "square")
                    Text(todos.title)
                    Text(todos.note)
                }
            }
        }
    }

