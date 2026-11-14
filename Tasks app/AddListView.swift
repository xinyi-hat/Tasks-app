import SwiftUI
import SwiftData

struct AddListView: View {
    @AppStorage("Title") var title: String = ""
    @AppStorage("Note") var note: String = ""
    @Environment(\.dismiss) var dismiss
    @Query private var todos: [Todo]
    @Environment(\.modelContext) var context
    var onSave: () -> Void
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            VStack {
                Group {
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
                        Spacer()
                        Button {
                            addToDo()
                            dismiss()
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
                    Spacer()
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
}
