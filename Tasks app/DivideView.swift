import SwiftUI
import SwiftData

struct DivideView: View {
    @State private var isShowingSheet: Bool = false
    @Query private var task: [Tasks]
    
    var body: some View {
        Button {
            isShowingSheet = true
        } label: {
            Image(systemName: "plus")
                .font(.system(size:40))
                .frame(width: 70, height: 70)
                .foregroundStyle(Color.white)
                .background(.blue.opacity(0.7))
                .cornerRadius(200)
        }
        .sheet(isPresented: $isShowingSheet) {
            AddTaskView()
        }
    }
}

#Preview {
        DivideView()
}
