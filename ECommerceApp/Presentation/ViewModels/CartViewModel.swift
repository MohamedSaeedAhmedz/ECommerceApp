import Foundation

@Observable
class CartViewModel {
    
    var items: [CartItem] = []

    var totalPrice: Double {
        items.reduce(0) { $0 + $1.product.price * Double($1.quantity) }
    }

    func add(product: Product, quantity: Int, size: Int, colorName: String) {
        items.append(CartItem(product: product, quantity: quantity, size: size, colorName: colorName))
    }

    func remove(item: CartItem) {
        items.removeAll { $0.id == item.id }
    }
}
