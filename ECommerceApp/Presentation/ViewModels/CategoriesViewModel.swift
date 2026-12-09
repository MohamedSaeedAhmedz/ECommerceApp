import Foundation

@Observable
class CategoriesViewModel {

    var categories: [Category] = []
    var products: [Product] = []
    var isLoading = false
    var errorMessage = ""

    let getCategoriesUseCase: GetCategoriesUseCase
    let getProductsUseCase: GetProductsUseCase

    init(getCategoriesUseCase: GetCategoriesUseCase, getProductsUseCase: GetProductsUseCase) {
        self.getCategoriesUseCase = getCategoriesUseCase
        self.getProductsUseCase = getProductsUseCase
    }

    func load() async {
        isLoading = true
        do {
            categories = try await getCategoriesUseCase.execute()
            products = try await getProductsUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
