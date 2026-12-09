import Foundation

struct Product: Identifiable {
    let id: String
    let name: String
    let price: Double
    let oldPrice: Double?
    let rating: Double
    let imageURL: String
    let sold: Int
    let categoryId: String
    let description: String
}
