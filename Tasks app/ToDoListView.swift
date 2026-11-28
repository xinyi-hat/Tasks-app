import SwiftUI
import SwiftData

struct ToDoListView: View {
    @State private var isSheetShow = false
    @State private var displayImage: Image? = Image(systemName: "square")
    @State private var isShowing: Bool = true
    @Query private var todos: [Todo]
    @Query private var shoppingLists: [ShoppingList]
    
    var body: some View {
        ScrollView {
            VStack {
                VStack {
                    Text("○やること")
                        .font(Font.system(.title, design: .rounded))
                        .bold()
                    ForEach(todos) { todos in
                        TodorowView(todos: todos)
                    }
                }
                Spacer()
                VStack {
                    Text("○買うもの")
                        .font(Font.system(.title, design: .rounded))
                        .bold()
                    ForEach(shoppingLists) { shoppinglists in
                        ShoppingrowView(shoppingLists: shoppinglists)
                    }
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
                .sheet(isPresented: $isSheetShow) {
                    AddListView {
                        isSheetShow = false
                    }
                }
            }
        }
    }
}
