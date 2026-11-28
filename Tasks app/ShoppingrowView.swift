import SwiftUI
import SwiftData

struct ShoppingrowView: View {
    let shoppingLists: ShoppingList
    @State private var displayImage: Image? = Image(systemName: "square")
    @Environment(\.modelContext) private var modelContext
    @State private var isChecked: Bool = false
    
    var body: some View {
            Button {
                isChecked = true
                
                Task {
                    try? await Task.sleep(for: .seconds(0.5))
                    modelContext.delete(shoppingLists)
                }
            } label: {
                HStack {
                    Image(systemName: isChecked ? "checkmark.square" : "square")
                    Text(shoppingLists.thing)
                    Text(shoppingLists.memo)
                }
            }
        }
}
