//
//  ProductRepositoryProtocol.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 06/12/2026.
//

import Foundation


protocol ProductRepository {
    
    func fetchProducts() async throws -> [Product] 
    
    
}
