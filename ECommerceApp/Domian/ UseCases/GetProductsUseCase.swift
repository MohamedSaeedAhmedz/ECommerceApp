//
//  GetProductsUseCase.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 06/12/2026.
//

import Foundation


struct GetProductsUseCase {
    
    let repository : ProductRepository
    
    init(repository: ProductRepository) {
        self.repository = repository
        
        
        
        }
    
    func execute() async throws -> [Product]  {
        
    
        return try await repository.fetchProducts()



     }
}
