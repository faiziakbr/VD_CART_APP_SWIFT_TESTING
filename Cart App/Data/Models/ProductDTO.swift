//
//  ProductDTO.swift
//  Cart App
//
//  Created by Faizan Akbar on 12/02/2025.
//

import Foundation

struct WelcomeDTO: Codable {
    let products: [ProductDTO]
    let total, skip, limit: Int
}

struct ProductDTO: Codable {
    let id: Int
    let title: String
    let description: String?
//    let category: Category
    let price: Double?
    let discountPercentage: Double?
    let rating: Double?
    let stock: Int?
    let tags: [String]?
    let brand: String?
    let sku: String?
    let weight: Int?
//    let dimensions: Dimensions
    let warrantyInformation: String?
    let shippingInformation: String?
//    let availabilityStatus: AvailabilityStatus
//    let reviews: [Review]
//    let returnPolicy: ReturnPolicy
    let minimumOrderQuantity: Int?
//    let meta: Meta
    let images: [String]?
    let thumbnail: String?
}
