import SwiftUI

struct CartView: View {
    @State private var searchText = ""
    @State private var showSearch = false
    @Environment(\.dismiss) var dismiss
    @Environment(CartViewModel.self) var cartViewModel

    var filteredItems: [CartItem] {
        if searchText.isEmpty {
            return cartViewModel.items
        } else {
            return cartViewModel.items.filter {
                $0.product.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )
                }

                Spacer()

                Text("Cart")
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

                Image(systemName: "cart")
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )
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
            }

            if cartViewModel.items.isEmpty {
                Spacer()

                Text("Your cart is empty")
                    .foregroundStyle(.gray)
                    .frame(maxWidth: .infinity)

                Spacer()
            } else if filteredItems.isEmpty {
                Spacer()

                Text("No products found")
                    .foregroundStyle(.gray)
                    .frame(maxWidth: .infinity)

                Spacer()
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        ForEach(filteredItems) { item in
                            HStack(spacing: 12) {
                                AsyncImage(url: URL(string: item.product.imageURL)) { image in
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
                                        Text(item.product.name)
                                            .font(.headline)
                                            .foregroundStyle(
                                                Color(
                                                    red: 0,
                                                    green: 65 / 255,
                                                    blue: 130 / 255
                                                )
                                            )
                                            .lineLimit(2)

                                        Spacer()

                                        Button {
                                            cartViewModel.remove(item: item)
                                        } label: {
                                            Image(systemName: "trash")
                                                .foregroundStyle(
                                                    Color(
                                                        red: 0,
                                                        green: 65 / 255,
                                                        blue: 130 / 255
                                                    )
                                                )
                                        }
                                    }

                                    Text("\(item.colorName) | Size: \(item.size)")
                                        .font(.subheadline)
                                        .foregroundStyle(.gray)

                                    HStack {
                                        Text("EGP \(Int(item.product.price))")
                                            .font(.headline)
                                            .foregroundStyle(
                                                Color(
                                                    red: 0,
                                                    green: 65 / 255,
                                                    blue: 130 / 255
                                                )
                                            )

                                        Spacer()

                                        HStack(spacing: 12) {
                                            Button {
                                                if item.quantity > 1,
                                                   let index = cartViewModel.items.firstIndex(where: { $0.id == item.id }) {
                                                    cartViewModel.items[index].quantity -= 1
                                                }
                                            } label: {
                                                Image(systemName: "minus.circle")
                                                    .foregroundStyle(.white)
                                            }

                                            Text("\(item.quantity)")
                                                .font(.headline)
                                                .foregroundStyle(.white)
                                                .frame(width: 24)

                                            Button {
                                                if let index = cartViewModel.items.firstIndex(where: { $0.id == item.id }) {
                                                    cartViewModel.items[index].quantity += 1
                                                }
                                            } label: {
                                                Image(systemName: "plus.circle")
                                                    .foregroundStyle(.white)
                                            }
                                        }
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            Color(
                                                red: 0,
                                                green: 65 / 255,
                                                blue: 130 / 255
                                            )
                                        )
                                        .cornerRadius(20)
                                    }
                                }
                            }
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                    }
                }

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Total price")
                            .font(.subheadline)
                            .foregroundStyle(.gray)

                        Text("EGP \(Int(cartViewModel.totalPrice))")
                            .font(.headline)
                            .foregroundStyle(
                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                            )
                    }

                    Spacer()

                    Button {
                    } label: {
                        HStack {
                            Text("Check Out")
                            Image(systemName: "arrow.right")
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
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    CartView()
        .environment(CartViewModel())
}
