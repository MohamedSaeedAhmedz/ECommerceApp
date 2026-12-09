import Foundation

struct ProductRepositoryImpl: ProductRepository {

    func fetchProducts() async throws -> [Product] {
        guard let url = URL(string: "https://ecommerce.routemisr.com/api/v1/products?limit=100") else  {
            return []
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(ProductsResponse.self, from: data)

        return response.data.map { dto in
            Product(
                id: dto.id,
                name: dto.title,
                price: dto.priceAfterDiscount ?? dto.price,
                oldPrice: dto.priceAfterDiscount != nil ? dto.price : nil,
                rating: dto.ratingsAverage,
                imageURL: dto.imageCover,
                sold: dto.sold,
                categoryId: dto.category.id,
                description: dto.description,
            )
        }
    }
}
