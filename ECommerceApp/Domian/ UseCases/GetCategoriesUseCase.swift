//
//  GetCategoriesUseCase.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 07/12/2026.
//

import Foundation

struct GetCategoriesUseCase {
    
    let repository : CategoryRepository
    
    init(repository: CategoryRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> [Category] {
        
        return try await repository.fetchCategories()
        
        
    }
}
