import SwiftUI
import SwiftData

struct AddListView: View {
    @AppStorage("Title") var title: String = ""
    @AppStorage("Note") var note: String = ""
    @AppStorage("Thing") var thing: String = ""
    @AppStorage("Memo") var memo: String = ""
    @Environment(\.dismiss) var dismiss
    @Query private var todos: [Todo]
    @Query private var shoppingLists: [ShoppingList]
    @Environment(\.modelContext) var context
    @State private var istoDo: Bool = true
    @State var isToDoSelected: Bool = true
    
    var onSave: () -> Void
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            VStack {
                Group {
                        
                        if isToDoSelected == true {
                            VStack {
                                HStack {
                                    Button {
                                        dismiss()
                                    } label: {
                                        Text("×")
                                            .font(.system(size:50))
                                            .frame(width: 70, height: 70)
                                            .foregroundStyle(Color.blue)
                                            .background(.gray.opacity(0.2))
                                            .cornerRadius(200)
                                    }
                                    Button {
                                        addToDo()
                                        print(title)
                                        title = ""
                                        print(note)
                                        note = ""
                                        
                                    } label: {
                                        Image(systemName: "checkmark")
                                            .font(.system(size:30))
                                            .frame(width: 70, height: 70)
                                            .foregroundStyle(Color.white)
                                            .background(.blue.opacity(0.77))
                                            .cornerRadius(200)
                                    }
                                }
                                HStack {
                                    Text("Title")
                                        .font(.title)
                                        .bold()
                                    TextField("タイトルを追加", text: $title)
                                        .textFieldStyle(.plain)
                                        .overlay(alignment: .bottom){
                                            Rectangle()
                                                .frame(height: 1)
                                                .foregroundColor(.gray)
                                        }
                                }

                                HStack {
                                    Text("メモ ")
                                        .font(.title)
                                        .bold()
                                    TextField("メモを追加", text: $note)
                                        .textFieldStyle(.plain)
                                        .overlay(alignment: .bottom){
                                            Rectangle()
                                                .frame(height: 1)
                                                .foregroundColor(.gray)
                                        }
                                }
                            }
                        } else if isToDoSelected == false {
                            VStack {
                                HStack {
                                    Button {
                                        dismiss()
                                    } label: {
                                        Text("×")
                                            .font(.system(size:50))
                                            .frame(width: 70, height: 70)
                                            .foregroundStyle(Color.blue)
                                            .background(.gray.opacity(0.2))
                                            .cornerRadius(200)
                                    }
                                    Button {
                                        addShoppingList()
                                        print(thing)
                                        thing = ""
                                        print(memo)
                                        memo = ""
                                        
                                    } label: {
                                        Image(systemName: "checkmark")
                                            .font(.system(size:30))
                                            .frame(width: 70, height: 70)
                                            .foregroundStyle(Color.white)
                                            .background(.blue.opacity(0.77))
                                            .cornerRadius(200)
                                    }
                                }
                                HStack {
                                    Text("Title")
                                        .font(.title)
                                        .bold()
                                    TextField("買うものを追加", text: $thing)
                                        .textFieldStyle(.plain)
                                        .overlay(alignment: .bottom){
                                            Rectangle()
                                                .frame(height: 1)
                                                .foregroundColor(.gray)
                                        }
                                }
                                HStack {
                                    Text("メモ ")
                                        .font(.title)
                                        .bold()
                                    TextField("メモを追加", text: $memo)
                                        .textFieldStyle(.plain)
                                        .overlay(alignment: .bottom){
                                            Rectangle()
                                                .frame(height: 1)
                                                .foregroundColor(.gray)
                                        }
                                }
                            }
                        }
                        Spacer()
                    Picker("選択", selection: $isToDoSelected) {
                        Text("やることリスト").tag(true)
                        Text("買うものリスト").tag(false)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 300)
                }
                .frame(width: 300, height: 100)
                Spacer()
            }
        }
    }
    private func addToDo() {
        let Todo = Todo(title: title, note: note, isCompleted: false)
        context.insert(Todo)
        
        do {
            try context.save()
            
            onSave()
            
            title = ""
            note = ""
            
        } catch {
            print("保存エラー: \(error)")
        }
    }
    private func addShoppingList() {
        let shoppingLists = ShoppingList(thing: thing, memo: memo, isCompleted: false)
        context.insert(shoppingLists)
        
        do {
            try context.save()
            
            onSave()
            
            thing = ""
            memo = ""
            
        } catch {
            print("保存エラー: \(error)")
        }
    }
}
