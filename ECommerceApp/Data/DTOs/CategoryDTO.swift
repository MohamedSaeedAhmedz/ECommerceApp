//
//  CategoryDTO.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 07/12/2026.
//

import Foundation

struct CategoriesResponse: Decodable {
    let data: [CategoryDTO]
}

struct CategoryDTO: Decodable {
    let id: String
    let name: String
    let image: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name
        case image
    }
}
