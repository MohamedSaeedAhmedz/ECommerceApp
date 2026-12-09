import SwiftUI

enum HomeSheet: Identifiable {
    case cart
    case productList(Category)
    case details(Product)

    var id: String {
        switch self {
        case .cart:
            return "cart"
        case .productList(let category):
            return "category-\(category.id)"
        case .details(let product):
            return "product-\(product.id)"
        }
    }
}

struct HomeView: View {
    let onViewAllCategories: () -> Void

    @State private var viewModel = HomeViewModel(
        getCategoriesUseCase: GetCategoriesUseCase(repository: CategoryRepositoryImpl()),
        getProductsUseCase: GetProductsUseCase(repository: ProductRepositoryImpl())
    )
    @State private var searchText = ""
    @State private var activeSheet: HomeSheet?
    @Environment(CartViewModel.self) var cartViewModel
    @Environment(WishlistViewModel.self) var wishlistViewModel

    
    var filteredProducts: [Product] {
        if searchText.isEmpty {
            return Array(viewModel.products.prefix(10))
        } else {
            return viewModel.products.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    
    
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image("Logo2")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )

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

                ZStack(alignment: .leading) {
                    Color.yellow

                    VStack(alignment: .leading, spacing: 8) {
                        Text("UP TO")
                            .fontWeight(.bold)

                        Text("25% OFF")
                            .font(.title)
                            .fontWeight(.bold)

                        Text("For all Headphones\n& AirPods")

                        Button {
                            openShopNow()
                        } label: {
                            Text("Shop Now")
                                .foregroundStyle(.white)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(
                                    Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                )
                                .cornerRadius(10)
                        }
                    }
                    .padding()
                }
                .frame(height: 180)
                .cornerRadius(15)

                if viewModel.isLoading {
                    ProgressView()
                } else if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .foregroundStyle(.red)
                } else {
                    HStack {
                        Text("Categories")
                            .font(.title3)
                            .fontWeight(.bold)

                        Spacer()

                        Button {
                            onViewAllCategories()
                        } label: {
                            Text("view all")
                                .font(.subheadline)
                                .foregroundStyle(
                                    Color(red: 0, green: 65 / 255, blue: 130 / 255)
                                )
                        }
                    }

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible()),
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 16
                    ) {
                        ForEach(viewModel.categories.prefix(8)) { category in
                            VStack(spacing: 8) {
                                AsyncImage(url: URL(string: category.imageURL)) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Color.gray.opacity(0.2)
                                }
                                .frame(width: 70, height: 70)
                                .clipShape(Circle())
                                .allowsHitTesting(false)

                                Text(category.name)
                                    .font(.caption)
                                    .multilineTextAlignment(.center)
                                    .lineLimit(2)
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                activeSheet = .productList(category)
                            }
                        }
                    }

                    Text("Home Appliance")
                        .font(.title3)
                        .fontWeight(.bold)
                        .padding(.top, 8)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(filteredProducts) { product in
                                VStack(alignment: .leading, spacing: 8) {
                                    AsyncImage(url: URL(string: product.imageURL)) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    } placeholder: {
                                        Color.gray.opacity(0.2)
                                    }
                                    .frame(width: 150, height: 150)
                                    .clipShape(RoundedRectangle(cornerRadius: 15))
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
                                        .lineLimit(1)

                                    Text("EGP \(Int(product.price))")
                                        .font(.subheadline)
                                        .fontWeight(.bold)
                                }
                                .frame(width: 150)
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
        }
        .task {
            await viewModel.load()
        }
        .fullScreenCover(item: $activeSheet) { sheet in
            switch sheet {
            case .cart:
                CartView()
                    .environment(cartViewModel)

            case .productList(let category):
                ProductListView(
                    category: category,
                    products: viewModel.products.filter {
                        $0.categoryId == category.id
                    }
                )
                .environment(cartViewModel)
                .environment(wishlistViewModel)

            case .details(let product):
                ProductDetailsView(product: product, onBack: {
                    activeSheet = nil
                })
                .environment(cartViewModel)
                .environment(wishlistViewModel)
            }
        }
    }

    func openShopNow() {
        if let electronics = viewModel.categories.first(where: { $0.name == "Electronics" }) {
            activeSheet = .productList(electronics)
        }
    }
}
