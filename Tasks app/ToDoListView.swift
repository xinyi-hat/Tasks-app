import SwiftUI
import SwiftData

struct ToDoListView: View {
    @State private var isSheetShow = false
    @Query private var todos: [Todo]
    @AppStorage("Title") var title: String = ""
    @AppStorage("Note") var note: String = ""
    var body: some View {
        VStack {
            HStack {
                Text("○やること")
                    .font(Font.system(.title, design: .rounded))
                    .bold()
                ForEach(todos) { Todo in
                    VStack {
                        Text(title)
                        Text(note)
                    }
                }
                
            }
            .padding()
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
            AddListView {
                isSheetShow = false
            }
        }
    }
}
