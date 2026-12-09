import SwiftUI

enum ProductListSheet: Identifiable {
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

struct ProductListView: View {
    let category: Category
    let products: [Product]

    @State private var searchText = ""
    @State private var activeSheet: ProductListSheet?
    @Environment(\.dismiss) var dismiss
    @Environment(CartViewModel.self) var cartViewModel
    @Environment(WishlistViewModel.self) var wishlistViewModel
    
    
    
    var filteredProducts: [Product] {
        if searchText.isEmpty {
            return products
        } else {
            return products.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )
                }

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

                Text(category.name)
                    .font(.headline)
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )

                if products.isEmpty {
                    Text("No products yet")
                        .foregroundStyle(.gray)
                } else {
                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 16
                    ) {
                        ForEach(filteredProducts) { product in
                            VStack(alignment: .leading, spacing: 8) {
                                AsyncImage(url: URL(string: product.imageURL)) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Color.gray.opacity(0.2)
                                }
                                .frame(height: 140)
                                .clipped()
                                .allowsHitTesting(false)
                                .overlay(alignment: .topTrailing) {
                                    Button {
                                        wishlistViewModel.toggle(product: product)
                                    } label: {
                                        Image(systemName: wishlistViewModel.contains(product: product) ? "heart.fill" : "heart")
                                            .foregroundStyle(
                                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                            )
                                            .padding(6)
                                            .background(Color.white)
                                            .clipShape(Circle())
                                            .padding(8)
                                    }
                                }

                                Text(product.name)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(
                                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                    )
                                    .lineLimit(2)

                                Text(product.description)
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    .lineLimit(1)

                                HStack(spacing: 8) {
                                    Text("EGP \(Int(product.price))")
                                        .font(.subheadline)
                                        .foregroundStyle(
                                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                        )

                                    if let oldPrice = product.oldPrice {
                                        Text("\(Int(oldPrice)) EGP")
                                            .font(.caption)
                                            .foregroundStyle(.gray)
                                            .strikethrough()
                                    }
                                }

                                HStack {
                                    Text("Review (\(product.rating, specifier: "%.1f"))")
                                        .font(.caption)
                                        .foregroundStyle(
                                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                        )

                                    Image(systemName: "star.fill")
                                        .font(.caption)
                                        .foregroundStyle(.yellow)

                                    Spacer()

                                    Image(systemName: "plus")
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                        .frame(width: 36, height: 36)
                                        .background(
                                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                        )
                                        .clipShape(Circle())
                                }
                            }
                            .padding(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                            .contentShape(Rectangle())
                            .onTapGesture {
                                activeSheet = .details(product)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
        }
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
