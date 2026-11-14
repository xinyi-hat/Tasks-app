import SwiftUI
import _SwiftData_SwiftUI

struct ContentView: View {
    @Query private var todos: [Todo]
    var body: some View {
        TabView{
            Tab("ホーム", systemImage: "house.fill") {
                NavigationStack {
                    HomeView()
                }
            }
            Tab("ToDoリスト", systemImage: "list.bullet") {
                NavigationStack {
                    ToDoListView(todos: <#[Todo]#>)
                }
            }
            Tab("カレンダー", systemImage: "calendar") {
                NavigationStack {
                    CalendarView()
                }
            }
            Tab("記録", systemImage: "chart.bar.xaxis") {
                NavigationStack {
                    RecordView()
                }
            }
                Tab("プロフィール", systemImage: "person") {
                    NavigationStack {
                        ProfileView()
                    }
                }
            }
        }
    }


#Preview {
    ContentView()
}
