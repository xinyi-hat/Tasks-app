import SwiftUI
import SwiftData

struct ToDoListView: View {
    @State private var isSheetShow = false
    let todos: [Todo]
    var body: some View {
        VStack {
            HStack {
                Text("○やること")
                    .font(Font.system(.title, design: .rounded))
                    .bold()
                Spacer()
            }
            HStack {
                Text("○買うもの")
                    .font(Font.system(.title, design: .rounded))
                    .bold()
                Spacer()
            }
            Button {
                isSheetShow = true
                
            } label: {
                Text("＋")
                    .font(.system(size:30))
                    .frame(width: 70, height: 70)
                    .foregroundStyle(Color.white)
                    .background(.blue.opacity(0.77))
                    .cornerRadius(200)
            }
        }
        .sheet(isPresented: $isSheetShow) {
            AddListView()
        }
    }
}
#Preview {
    ToDoListView(todos: [
        Todo(title: "買い物に行く", note: "aa", isCompleted: true),
        Todo(title: "買い物に行く", note: "aa", isCompleted: true),
        Todo(title: "買い物に行く", note: "aa", isCompleted: true)
                        ])
        .modelContainer(for: Todo.self)
}
