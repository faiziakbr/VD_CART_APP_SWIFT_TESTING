//
//  PostRemoteDataSource.swift
//  Cart App
//
//  Created by Faizan Akbar on 12/02/2025.
//

import Combine

final class PostRemoteDataSource {
    
    func addProduct(title: String) -> AnyPublisher<ProductModel, Error> {
        return APIClient.shared.request(APIEndpoint.addProduct(title: title))
            .map { (dto: ProductDTO) in
                ProductModel(
                    id: dto.id,
                    title: dto.title,
                    description: dto.description ?? "",
                    price: dto.price ?? 0.0,
                    discountPercentage: dto.discountPercentage ?? 0.0,
                    rating: dto.rating ?? 0.0,
                    stock: dto.stock ?? 0,
                    tags: dto.tags ?? [],
                    brand: dto.brand,
                    sku: dto.sku ?? "",
                    weight: dto.weight ?? 0,
                    warrantyInformation: dto.warrantyInformation ?? "",
                    shippingInformation: dto.shippingInformation ?? "",
                    minimumOrderQuantity: dto.minimumOrderQuantity ?? 0,
                    images: dto.images ?? [],
                    thumbnail: dto.thumbnail ?? ""
                )
            }
            .eraseToAnyPublisher()
    }
}

