import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @State private var cartViewModel = CartViewModel()
    @State private var wishlistViewModel = WishlistViewModel()

    var body: some View {
        VStack(spacing: 0) {
            Group {
                if selectedTab == 0 {
                    HomeView(onViewAllCategories: {
                        selectedTab = 1
                    })
                } else if selectedTab == 1 {
                    NavigationStack {
                        CategoriesView()
                    }
                } else if selectedTab == 2 {
                    WishlistView()
                } else {
                    AccountView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            HStack {
                tabButton(icon: "house", index: 0)
                Spacer()
                tabButton(icon: "square.grid.2x2", index: 1)
                Spacer()
                tabButton(icon: "heart", index: 2)
                Spacer()
                tabButton(icon: "person", index: 3)
            }
            .padding(.horizontal, 32)
            .padding(.vertical, 12)
            .background(Color(red: 0, green: 65 / 255, blue: 130 / 255))
            .cornerRadius(28)
            .padding(.horizontal, 12)
            .padding(.bottom, 10)
        }
        .environment(cartViewModel)
        .environment(wishlistViewModel)
    }

    func tabButton(icon: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(
                    selectedTab == index
                        ? Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        : Color.white
                )
                .frame(width: 44, height: 44)
                .background(selectedTab == index ? Color.white : Color.clear)
                .clipShape(Circle())
        }
    }
}

