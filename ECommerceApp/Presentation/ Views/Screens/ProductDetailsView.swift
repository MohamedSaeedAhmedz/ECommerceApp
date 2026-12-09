import SwiftUI

struct ProductDetailsView: View {
    let product: Product
    let onBack: () -> Void

    @State private var quantity = 1
    @State private var selectedSize = 40
    @State private var selectedColor = 1
    @State private var showCart = false
    @State private var searchText = ""
    @State private var showSearch = false
    @State private var selectedProduct: Product?
    @State private var searchViewModel = SearchViewModel(
        getProductsUseCase: GetProductsUseCase(repository: ProductRepositoryImpl())
    )
    @Environment(CartViewModel.self) var cartViewModel
    @Environment(WishlistViewModel.self) var wishlistViewModel

    let sizes = [38, 39, 40, 41, 42]
    let colors: [Color] = [.black, .brown, .blue, .green, .pink]
    let colorNames = ["Black", "Brown", "Blue", "Green", "Pink"]

    var filteredProducts: [Product] {
        if searchText.isEmpty {
            return []
        } else {
            return searchViewModel.products.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Button {
                        onBack()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.title2)
                            .foregroundStyle(
                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                            )
                    }

                    Spacer()

                    Text("Product Details")
                        .font(.headline)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )

                    Spacer()

                    Button {
                        showSearch.toggle()
                        if !showSearch {
                            searchText = ""
                        }
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(
                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                            )
                    }

                    Button {
                        showCart = true
                    } label: {
                        Image(systemName: "cart")
                            .foregroundStyle(
                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                            )
                    }
                }

                if showSearch {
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

                    if !searchText.isEmpty && filteredProducts.isEmpty {
                        Text("No products found")
                            .foregroundStyle(.gray)
                    }

                    ForEach(filteredProducts) { searchProduct in
                        Button {
                            selectedProduct = searchProduct
                        } label: {
                            HStack(spacing: 12) {
                                AsyncImage(url: URL(string: searchProduct.imageURL)) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Color.gray.opacity(0.2)
                                }
                                .frame(width: 60, height: 60)
                                .clipped()
                                .allowsHitTesting(false)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(searchProduct.name)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(
                                            Color(
                                                red: 0,
                                                green: 65 / 255,
                                                blue: 130 / 255
                                            )
                                        )
                                        .multilineTextAlignment(.leading)

                                    Text("EGP \(Int(searchProduct.price))")
                                        .font(.subheadline)
                                        .foregroundStyle(.gray)
                                }

                                Spacer()
                            }
                        }
                    }
                }

                AsyncImage(url: URL(string: product.imageURL)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.2)
                }
                .frame(height: 300)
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
                            .padding(8)
                            .background(Color.white)
                            .clipShape(Circle())
                            .shadow(radius: 2)
                            .padding(12)
                    }
                }

                HStack(alignment: .top) {
                    Text(product.name)
                        .font(.headline)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )

                    Spacer()

                    Text("EGP \(Int(product.price))")
                        .font(.headline)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )
                }

                HStack(spacing: 12) {
                    Text("\(product.sold) Sold")
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(
                                    Color(red: 0, green: 65 / 255, blue: 130 / 255),
                                    lineWidth: 1
                                )
                        )

                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)

                        Text("\(product.rating, specifier: "%.1f")")
                    }
                    .font(.subheadline)

                    Spacer()

                    HStack(spacing: 12) {
                        Button {
                            if quantity > 1 {
                                quantity -= 1
                            }
                        } label: {
                            Image(systemName: "minus.circle")
                                .foregroundStyle(.white)
                        }

                        Text("\(quantity)")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(width: 24)

                        Button {
                            quantity += 1
                        } label: {
                            Image(systemName: "plus.circle")
                                .foregroundStyle(.white)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )
                    .cornerRadius(20)
                }

                Text("Description")
                    .font(.headline)
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )

                Text(product.description)
                    .font(.subheadline)
                    .foregroundStyle(.gray)

                Text("Size")
                    .font(.headline)
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )

                HStack(spacing: 12) {
                    ForEach(sizes, id: \.self) { size in
                        Button {
                            selectedSize = size
                        } label: {
                            Text("\(size)")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundStyle(
                                    selectedSize == size
                                        ? Color.white
                                        : Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                )
                                .frame(width: 42, height: 42)
                                .background(
                                    selectedSize == size
                                        ? Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                        : Color.white
                                )
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(
                                            Color(
                                                red: 0,
                                                green: 65 / 255,
                                                blue: 130 / 255
                                            ),
                                            lineWidth: 1
                                        )
                                )
                        }
                    }
                }

                Text("Color")
                    .font(.headline)
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )

                HStack(spacing: 12) {
                    ForEach(Array(colors.enumerated()), id: \.offset) { index, color in
                        Button {
                            selectedColor = index
                        } label: {
                            Circle()
                                .fill(color)
                                .frame(width: 42, height: 42)
                                .overlay {
                                    if selectedColor == index {
                                        Image(systemName: "checkmark")
                                            .foregroundStyle(.white)
                                            .fontWeight(.bold)
                                    }
                                }
                        }
                    }
                }

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Total price")
                            .font(.subheadline)
                            .foregroundStyle(.gray)

                        Text("EGP \(Int(product.price) * quantity)")
                            .font(.headline)
                            .foregroundStyle(
                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                            )
                    }

                    Spacer()

                    Button {
                        cartViewModel.add(
                            product: product,
                            quantity: quantity,
                            size: selectedSize,
                            colorName: colorNames[selectedColor]
                        )
                        onBack()
                    } label: {
                        HStack {
                            Image(systemName: "cart")
                            Text("Add to cart")
                        }
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )
                        .cornerRadius(25)
                    }
                }
            }
            .padding(.horizontal, 16)
        }
        .task {
            await searchViewModel.load()
        }
        .sheet(isPresented: $showCart) {
            CartView()
                .environment(cartViewModel)
        }
        .fullScreenCover(item: $selectedProduct) { searchProduct in
            ProductDetailsView(product: searchProduct, onBack: {
                selectedProduct = nil
            })
            .environment(cartViewModel)
            .environment(wishlistViewModel)
        }
    }
}
