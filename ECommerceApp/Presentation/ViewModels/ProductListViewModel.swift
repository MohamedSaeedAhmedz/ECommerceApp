//
//  ProductListViewModel.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 06/12/2026.
//

import Foundation


@Observable
class ProductListViewModel{
    
    var products:[Product] = []
    
    var isLoading = false
    
    var getProductsUseCase : GetProductsUseCase
    
    init(getProductsUseCase: GetProductsUseCase) {
        self.getProductsUseCase = getProductsUseCase
    }
    
    func load() async {
        isLoading = true
        do {
            products = try await  getProductsUseCase.execute()
            
        }catch {
           print("error")
        }
        isLoading = false
    }
    
    
    
}
