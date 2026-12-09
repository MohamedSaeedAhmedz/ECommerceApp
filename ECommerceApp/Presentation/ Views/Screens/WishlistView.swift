import SwiftUI

enum WishlistSheet: Identifiable {
    case cart
    case details(Product)

    var id: String {
        switch self {
        case .cart:
            return "cart"
        case .details(let product):
            return product.id
        }
    }
}

struct WishlistView: View {
    @State private var searchText = ""
    @State private var activeSheet: WishlistSheet?
    @Environment(CartViewModel.self) var cartViewModel
    @Environment(WishlistViewModel.self) var wishlistViewModel
    
    
    var filteredProducts: [Product] {
        if searchText.isEmpty {
            return wishlistViewModel.products
        } else {
            return wishlistViewModel.products.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image("Logo2")

            HStack(spacing: 12) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.gray)

                    TextField("what do you search for?", text: $searchText)
                }
                .padding()
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255),
                            lineWidth: 1
                        )
                )

                Button {
                    activeSheet = .cart
                } label: {
                    Image(systemName: "cart")
                        .font(.title2)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )
                }
            }

            if wishlistViewModel.products.isEmpty {
                Spacer()

                Text("Your wishlist is empty")
                    .foregroundStyle(.gray)
                    .frame(maxWidth: .infinity)

                Spacer()
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        ForEach(filteredProducts) { product in
                            HStack(spacing: 12) {
                                AsyncImage(url: URL(string: product.imageURL)) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Color.gray.opacity(0.2)
                                }
                                .frame(width: 110, height: 110)
                                .clipped()
                                .allowsHitTesting(false)

                                VStack(alignment: .leading, spacing: 8) {
                                    HStack(alignment: .top) {
                                        Text(product.name)
                                            .font(.headline)
                                            .foregroundStyle(
                                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                            )
                                            .lineLimit(2)

                                        Spacer()

                                        Button {
                                            wishlistViewModel.toggle(product: product)
                                        } label: {
                                            Image(systemName: "heart.fill")
                                                .foregroundStyle(
                                                    Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                                )
                                                .padding(6)
                                                .background(Color.white)
                                                .clipShape(Circle())
                                                .shadow(radius: 2)
                                        }
                                    }

                                    Text(product.description)
                                        .font(.subheadline)
                                        .foregroundStyle(.gray)
                                        .lineLimit(1)

                                    HStack(spacing: 8) {
                                        Text("EGP \(Int(product.price))")
                                            .font(.headline)
                                            .foregroundStyle(
                                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                            )

                                        if let oldPrice = product.oldPrice {
                                            Text("\(Int(oldPrice)) EGP")
                                                .font(.caption)
                                                .foregroundStyle(.gray)
                                                .strikethrough()
                                        }

                                        Spacer()

                                        Button {
                                            cartViewModel.add(
                                                product: product,
                                                quantity: 1,
                                                size: 40,
                                                colorName: "Brown"
                                            )
                                        } label: {
                                            Text("Add to Cart")
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                                .foregroundStyle(.white)
                                                .padding(.horizontal, 14)
                                                .padding(.vertical, 10)
                                                .background(
                                                    Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                                )
                                                .cornerRadius(20)
                                        }
                                    }
                                }
                            }
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            .contentShape(Rectangle())
                            .onTapGesture {
                                activeSheet = .details(product)
                            }
                        }
                    }
                }
            }
        }
        .padding(.horizontal, 16)
        .fullScreenCover(item: $activeSheet) { sheet in
            switch sheet {
            case .cart:
                CartView()
                    .environment(cartViewModel)

            case .details(let product):
                ProductDetailsView(product: product, onBack: {
                    activeSheet = nil
                })
                .environment(cartViewModel)
                .environment(wishlistViewModel)
            }
        }
    }
}

#Preview {
    WishlistView()
        .environment(CartViewModel())
        .environment(WishlistViewModel())
}
