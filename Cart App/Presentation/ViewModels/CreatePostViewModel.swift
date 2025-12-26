//
//  CreatePostViewModel.swift
//  Cart App
//
//  Created by Faizan Akbar on 12/02/2025.
//

import UIKit
import Combine

final class CreatePostViewModel {
    @Published var isLoading: Bool = false
    @Published var postCreated: Bool = false
    @Published var errorMessage: String?
    
    private let createPostUseCase: CreatePostUseCase
    private var cancellables = Set<AnyCancellable>()
    
    init(createPostUseCase: CreatePostUseCase = CreatePostUseCase()) {
        self.createPostUseCase = createPostUseCase
    }
    
    func createPost(title: String) {
        guard !title.isEmpty else {
            errorMessage = "Please fill in the title field"
            return
        }
        
        isLoading = true
        errorMessage = nil
        postCreated = false
        
        // Only send title to the API (description is optional in UI but not sent to API)
        createPostUseCase.execute(title: title)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                guard let self else { return }
                isLoading = false
                if case .failure(let error) = completion {
                    errorMessage = "Failed to create product: \(error.localizedDescription)"
                }
            }, receiveValue: { [weak self] product in
                guard let self else { return }
                postCreated = true
                print("Product created successfully with ID: \(product.id)")
            })
            .store(in: &cancellables)
    }
}

