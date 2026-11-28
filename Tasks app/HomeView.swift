import SwiftUI

struct HomeView: View {
    var body: some View {
       
        NavigationLink{
            DivideView()
        } label: {
            Image(systemName: "scissors")
                .font(.system(size:30))
                .frame(width: 70, height: 70)
                .foregroundStyle(Color.blue)
                .background(.gray.opacity(0.2))
                .cornerRadius(200)
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
