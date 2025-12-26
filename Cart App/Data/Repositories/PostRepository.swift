//
//  PostRepository.swift
//  Cart App
//
//  Created by Faizan Akbar on 12/02/2025.
//

import Combine

protocol PostRepository {
    func addProduct(title: String) -> AnyPublisher<ProductModel, Error>
}

final class PostRepositoryImp: PostRepository {
    
    private let remoteDataSource: PostRemoteDataSource
    
    init(remoteDataSource: PostRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }
    
    func addProduct(title: String) -> AnyPublisher<ProductModel, Error> {
        return remoteDataSource.addProduct(title: title)
    }
}

