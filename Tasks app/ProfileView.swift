import SwiftUI

struct ProfileView: View {
    let ProfileItems: [String] = ["名前", "肩書き", "得意分野", "苦手分野", "好きなこと", "嫌いなこと"]
    @State private var image: UIImage?
    @State private var showPhotoLibrary: Bool = false
    @AppStorage("Name") var name: String = ""
    @AppStorage("Role") var role: String = ""
    @AppStorage("GoodAt") var goodAt: String = ""
    @AppStorage("BadAt") var badAt: String = ""
    @AppStorage("like") var like: String = ""
    @AppStorage("dislike") var dislike: String = ""
    @AppStorage("Image") var imageData: Data?
    
    var body: some View {
        ZStack {
            VStack {
                Group {
                    if let imageData, let savedData = UIImage(data: imageData) {
                        Image(uiImage: savedData)//appstorageに保存したデータの形から表示する形に戻す
                            .resizable()
                    } else {
                        Image("ProfileImage")
                            .resizable()
                    }
                }
                        .scaledToFill()
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .overlay {
                            Circle()
                                .stroke(Color.gray, lineWidth: 2)
                        }
                        .shadow(radius: 5)
                Text("プロフィール")
                Button {
                    showPhotoLibrary = true
                } label: {
                    Text("画像を選択")
                }
                List{
                    ForEach(ProfileItems, id: \.self) { name in
                        NavigationLink(destination: DetailView(ProfileItemsName: name)) {
                            HStack {
                                Text(name)
                            }
                        }
                    }
                }
            }
            .sheet(isPresented: $showPhotoLibrary) {
                ImagePicker(
                    image: $image,
                    sourceType: .photoLibrary
                )
                    .ignoresSafeArea()
            }
            .onChange(of: image) {oldValue, newValue in
                if let image = newValue {
                    imageData = image.jpegData(compressionQuality: 0.5)//圧縮（0.5~0.8がいい）
                }
            }
        }
    }
}
#Preview {
    NavigationStack {
        ProfileView()
    }
}
