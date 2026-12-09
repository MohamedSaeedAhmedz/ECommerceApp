//
//  CartItem.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 08/12/2026.
//

import Foundation

struct CartItem: Identifiable {
    let id = UUID()
    let product: Product
    var quantity: Int
    let size: Int
    let colorName: String
}
