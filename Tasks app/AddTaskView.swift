import SwiftUI
import SwiftData

struct AddTaskView: View {
    @Query private var task: [Tasks]
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    AddTaskView()
}
