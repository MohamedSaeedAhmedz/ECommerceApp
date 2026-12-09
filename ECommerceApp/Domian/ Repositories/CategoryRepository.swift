//
//  CategoryRepository.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 07/12/2026.
//

import Foundation


protocol CategoryRepository {
    func fetchCategories() async throws -> [Category]
}
