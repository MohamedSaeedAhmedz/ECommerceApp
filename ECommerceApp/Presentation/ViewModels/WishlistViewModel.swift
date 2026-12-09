//
//  WishlistViewModel.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 09/12/2026.
//

import Foundation

@Observable

class WishlistViewModel {
    
    var products : [Product] = []

    func contains (product: Product) -> Bool{
        
        products.contains{$0.id == product.id}
        
        
    }
    
    func toggle(product: Product) {
        if contains(product: product) {
            products.removeAll { $0.id == product.id }
        } else {
            products.append(product)
        }
    }
    
        
        
    
    
    
}
