import SwiftUI

enum CategoriesSheet: String, Identifiable {
    case productList
    case cart

    var id: String { rawValue }
}

struct CategoriesView: View {
    @State private var viewModel = CategoriesViewModel(
        getCategoriesUseCase: GetCategoriesUseCase(repository: CategoryRepositoryImpl()),
        getProductsUseCase: GetProductsUseCase(repository: ProductRepositoryImpl())
    )
    @State private var searchText = ""
    @State private var selectedIndex = 1
    @State private var activeSheet: CategoriesSheet?
    @Environment(CartViewModel.self) var cartViewModel
    @Environment(WishlistViewModel.self) var wishlistViewModel

    var filteredProducts: [Product] {
        guard viewModel.categories.indices.contains(selectedIndex) else {
            return []
        }

        let categoryProducts = viewModel.products.filter {
            $0.categoryId == viewModel.categories[selectedIndex].id
        }

        if searchText.isEmpty {
            return Array(categoryProducts.prefix(9))
        } else {
            return categoryProducts.filter {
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

            if viewModel.isLoading {
                ProgressView()
                Spacer()
            } else if !viewModel.errorMessage.isEmpty {
                Text(viewModel.errorMessage)
                    .foregroundStyle(.red)
                Spacer()
            } else {
                HStack(alignment: .top, spacing: 16) {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 0) {
                            ForEach(
                                Array(viewModel.categories.enumerated()),
                                id: \.offset
                            ) { index, category in
                                Button {
                                    selectedIndex = index
                                } label: {
                                    HStack(spacing: 8) {
                                        if selectedIndex == index {
                                            RoundedRectangle(cornerRadius: 3)
                                                .fill(
                                                    Color(
                                                        red: 0,
                                                        green: 65 / 255,
                                                        blue: 130 / 255
                                                    )
                                                )
                                                .frame(width: 5, height: 36)
                                        }

                                        Text(category.name)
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

                                        Spacer()
                                    }
                                    .padding(.vertical, 14)
                                    .padding(.horizontal, 8)
                                    .background(
                                        selectedIndex == index
                                            ? Color.white
                                            : Color.gray.opacity(0.1)
                                    )
                                }
                            }
                        }
                    }
                    .frame(width: 130)

                    ScrollView(showsIndicators: false) {
                        if viewModel.categories.indices.contains(selectedIndex) {
                            VStack(alignment: .leading, spacing: 12) {
                                Text(viewModel.categories[selectedIndex].name)
                                    .font(.headline)
                                    .foregroundStyle(
                                        Color(
                                            red: 0,
                                            green: 65 / 255,
                                            blue: 130 / 255
                                        )
                                    )

                                AsyncImage(
                                    url: URL(
                                        string: viewModel.categories[selectedIndex].imageURL
                                    )
                                ) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Color.gray.opacity(0.2)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 110)
                                .clipped()
                                .allowsHitTesting(false)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(alignment: .leading) {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(viewModel.categories[selectedIndex].name)
                                            .font(.headline)
                                            .foregroundStyle(
                                                Color(
                                                    red: 0,
                                                    green: 65 / 255,
                                                    blue: 130 / 255
                                                )
                                            )

                                        Button {
                                            activeSheet = .productList
                                        } label: {
                                            Text("Shop Now")
                                                .font(.subheadline)
                                                .foregroundStyle(.white)
                                                .padding(.horizontal, 16)
                                                .padding(.vertical, 8)
                                                .background(
                                                    Color(
                                                        red: 0,
                                                        green: 65 / 255,
                                                        blue: 130 / 255
                                                    )
                                                )
                                                .cornerRadius(10)
                                        }
                                    }
                                    .padding(.leading, 12)
                                }

                                if filteredProducts.isEmpty {
                                    Text("No products yet")
                                        .font(.subheadline)
                                        .foregroundStyle(.gray)
                                        .padding(.top, 16)
                                }

                                LazyVGrid(
                                    columns: [
                                        GridItem(.flexible()),
                                        GridItem(.flexible()),
                                        GridItem(.flexible())
                                    ],
                                    spacing: 12
                                ) {
                                    ForEach(filteredProducts) { product in
                                        VStack(spacing: 6) {
                                            AsyncImage(url: URL(string: product.imageURL)) { image in
                                                image
                                                    .resizable()
                                                    .scaledToFill()
                                            } placeholder: {
                                                Color.gray.opacity(0.2)
                                            }
                                            .frame(height: 80)
                                            .clipShape(RoundedRectangle(cornerRadius: 10))
                                            .allowsHitTesting(false)

                                            Text(product.name)
                                                .font(.caption)
                                                .multilineTextAlignment(.center)
                                                .lineLimit(2)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                .frame(maxHeight: .infinity)
            }
        }
        .padding(.horizontal, 16)
        .task {
            await viewModel.load()
        }
        .fullScreenCover(item: $activeSheet) { sheet in
            if sheet == .cart {
                CartView()
                    .environment(cartViewModel)
            } else if viewModel.categories.indices.contains(selectedIndex) {
                ProductListView(
                    category: viewModel.categories[selectedIndex],
                    products: viewModel.products.filter {
                        $0.categoryId == viewModel.categories[selectedIndex].id
                    }
                )
                .environment(cartViewModel)
                .environment(wishlistViewModel)
            }
        }
    }
}
