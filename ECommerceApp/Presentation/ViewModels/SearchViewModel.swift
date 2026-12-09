//
//  SearchViewModel.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 09/12/2026.
//

import Foundation

@Observable
class SearchViewModel {
    var products: [Product] = []
    var errorMessage = ""

    private let getProductsUseCase: GetProductsUseCase

    init(getProductsUseCase: GetProductsUseCase) {
        self.getProductsUseCase = getProductsUseCase
    }

    func load() async {
        do {
            products = try await getProductsUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
