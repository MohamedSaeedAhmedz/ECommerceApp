import Foundation

struct CategoryRepositoryImpl: CategoryRepository {

    func fetchCategories() async throws -> [Category] {
        guard let url = URL(string: "https://ecommerce.routemisr.com/api/v1/categories") else {
            return []
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(CategoriesResponse.self, from: data)

        return response.data.map { dto in
            Category(id: dto.id, name: dto.name, imageURL: dto.image)
        }
    }
}
