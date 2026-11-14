import SwiftUI

struct DetailView: View {
    let ProfileItems: [String] = ["名前", "肩書き", "得意分野", "苦手分野", "好きなこと", "嫌いなこと"]
    let ProfileItemsName: String
    @AppStorage("Name") var name: String = ""
    @AppStorage("Role") var role: String = ""
    @AppStorage("GoodAt") var goodAt: String = ""
    @AppStorage("BadAt") var badAt: String = ""
    @AppStorage("like") var like: String = ""
    @AppStorage("dislike") var dislike: String = ""

    var body: some View {
        VStack{
            Text(ProfileItemsName)
            switch ProfileItemsName {
            case "名前":
                TextField("名前", text: $name)
            case "肩書き":
                TextField("肩書き", text: $role)
            case "得意分野":
                TextField("得意分野", text: $goodAt)
            case "苦手分野":
                TextField("苦手分野", text: $badAt)
            case "好きなこと":
                TextField("好きなこと", text: $like)
            case "嫌いなこと":
                TextField("嫌いなこと", text: $dislike)
            default:
                Text("該当するものがありません")
            }
        }
    }
}
