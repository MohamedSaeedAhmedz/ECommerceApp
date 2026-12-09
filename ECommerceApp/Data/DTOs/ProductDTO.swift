import Foundation

struct ProductsResponse: Decodable {
    let data: [ProductDTO]
}

struct ProductDTO: Decodable {
    let id: String
    let title: String
    let price: Double
    let priceAfterDiscount: Double?
    let imageCover: String
    let ratingsAverage: Double
    let sold: Int
    let description: String
    let category: ProductCategoryDTO
    

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title
        case price
        case priceAfterDiscount
        case imageCover
        case ratingsAverage
        case sold
        case description
        case category
        
    }
}

struct ProductCategoryDTO: Decodable {
    let id: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
    }
}
