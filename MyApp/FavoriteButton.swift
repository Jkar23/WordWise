import SwiftUI

// Uses my own @Binding so the parent view's state gets updated
struct FavoriteButton: View {
    @Binding var isFavorite: Bool

    var body: some View {
        Button {
            isFavorite.toggle()
        } label: {
            Image(systemName: isFavorite ? "star.fill" : "star")
                .font(.title2)
                .foregroundStyle(isFavorite ? .yellow : .gray)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    FavoriteButton(isFavorite: .constant(true))
}
