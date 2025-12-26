//
//  CreatePostUseCase.swift
//  Cart App
//
//  Created by Faizan Akbar on 12/02/2025.
//

import Combine

final class CreatePostUseCase {
    private let repository: PostRepository
    
    init(repository: PostRepository = PostRepositoryImp(remoteDataSource: PostRemoteDataSource())) {
        self.repository = repository
    }
    
    func execute(title: String) -> AnyPublisher<ProductModel, Error> {
        return repository.addProduct(title: title)
    }
}

