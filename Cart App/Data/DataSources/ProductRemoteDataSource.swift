//
//  ProductRemoteDataSource.swift
//  Cart App
//
//  Created by Faizan Akbar on 12/02/2025.
//

import Combine

final class ProductRemoteDataSource {
    
    func fetchProducts(limit: Int, skip: Int) -> AnyPublisher<WelcomeModel, Error> {
        return APIClient.shared.request(APIEndpoint.getProducts(limit: limit, skip: skip))
            .map { (dto: WelcomeDTO) in
                WelcomeModel(products: dto.products.map { productDTO in
                    ProductModel(
                        id: productDTO.id,
                        title: productDTO.title,
                        description: productDTO.description ?? "",
                        price: productDTO.price ?? 0.0,
                        discountPercentage: productDTO.discountPercentage ?? 0.0,
                        rating: productDTO.rating ?? 0.0,
                        stock: productDTO.stock ?? 0,
                        tags: productDTO.tags ?? [],
                        brand: productDTO.brand,
                        sku: productDTO.sku ?? "",
                        weight: productDTO.weight ?? 0,
                        warrantyInformation: productDTO.warrantyInformation ?? "",
                        shippingInformation: productDTO.shippingInformation ?? "",
                        minimumOrderQuantity: productDTO.minimumOrderQuantity ?? 0,
                        images: productDTO.images ?? [],
                        thumbnail: productDTO.thumbnail ?? ""
                    )
                }, total: dto.total)
            }
            .eraseToAnyPublisher()
    }
}
