//
//  ContinuationTests.swift
//  Cart App
//
//  Created by Muhammad Faizan Akbar on 15/12/2025.
//

// Add this to Cart_AppTests.swift or create a new test file

import Testing
import Combine
import Foundation
@testable import Cart_App

struct ContinuationTests {
    
    // MARK: - APIClient Continuation Tests
    
    @Test
    func testAPIClientRequestWithContinuation() async throws {
        let endpoint = APIEndpoint.getProducts(limit: 4, skip: 0)
        
        let result: WelcomeDTO = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = APIClient.shared.request(endpoint)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        // Keep cancellable alive until completion
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        // Keep cancellable alive until value is received
                        _ = cancellable
                    }
                )
            
            // Store cancellable to prevent deallocation
            _ = cancellable
        }
        
        // Verify the result
        #expect(result.products.count <= 4, "Should receive at most 4 products")
        #expect(result.total >= 0, "Total should be non-negative")
        #expect(result.skip == 0, "Skip should be 0")
        #expect(result.limit == 4, "Limit should be 4")
    }
    
    @Test
    func testAPIClientRequestAddProductWithContinuation() async throws {
        let title = "Test Product"
        let endpoint = APIEndpoint.addProduct(title: title)
        
        let result: ProductDTO = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = APIClient.shared.request(endpoint)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        // Verify the result
        #expect(result.id > 0, "Product ID should be positive")
        #expect(!result.title.isEmpty, "Product title should not be empty")
    }
    
    // MARK: - ProductRemoteDataSource Continuation Tests
    
    @Test
    func testProductRemoteDataSourceFetchProductsWithContinuation() async throws {
        let dataSource = ProductRemoteDataSource()
        
        let result: WelcomeModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = dataSource.fetchProducts(limit: 5, skip: 0)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        // Verify the result
        #expect(result.products.count <= 5, "Should receive at most 5 products")
        #expect(result.total >= 0, "Total should be non-negative")
        
        // Verify product models are correctly mapped
        for product in result.products {
            #expect(product.id > 0, "Product ID should be positive")
            #expect(!product.title.isEmpty, "Product title should not be empty")
            #expect(product.price >= 0, "Product price should be non-negative")
        }
    }
    
    // Test arguments for different limit and skip combinations
    static let dataSourceTestParameters: [(limit: Int, skip: Int)] = [
        (limit: 1, skip: 0),
        (limit: 10, skip: 0),
        (limit: 5, skip: 5),
        (limit: 20, skip: 10),
    ]
    
    @Test(arguments: dataSourceTestParameters)
    func testProductRemoteDataSourceWithParameters(limit: Int, skip: Int) async throws {
        let dataSource = ProductRemoteDataSource()
        
        let result: WelcomeModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = dataSource.fetchProducts(limit: limit, skip: skip)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.products.count <= limit, "Products count should not exceed limit")
        #expect(result.total >= 0, "Total should be non-negative")
    }
    
    // MARK: - PostRemoteDataSource Continuation Tests
    
    @Test
    func testPostRemoteDataSourceAddProductWithContinuation() async throws {
        let dataSource = PostRemoteDataSource()
        let title = "Continuation Test Product"
        
        let result: ProductModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = dataSource.addProduct(title: title)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        // Verify the result
        #expect(result.id > 0, "Product ID should be positive")
        #expect(!result.title.isEmpty, "Product title should not be empty")
        #expect(result.price >= 0, "Product price should be non-negative")
        #expect(result.rating >= 0 && result.rating <= 5, "Rating should be between 0 and 5")
    }
    
    // Test arguments for different product titles
    static let productTitles: [String] = [
        "Product A",
        "Product B",
        "Product with Spaces",
        "Product123",
    ]
    
    @Test(arguments: productTitles)
    func testPostRemoteDataSourceAddProductWithDifferentTitles(title: String) async throws {
        let dataSource = PostRemoteDataSource()
        
        let result: ProductModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = dataSource.addProduct(title: title)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.id > 0, "Product ID should be positive")
        #expect(!result.title.isEmpty, "Product title should not be empty")
    }
    
    // MARK: - ProductRepository Continuation Tests
    
    @Test
    func testProductRepositoryGetProductsWithContinuation() async throws {
        let repository = ProductRepositoryImp(remoteDataSource: ProductRemoteDataSource())
        
        let result: WelcomeModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = repository.getProducts(limit: 8, skip: 0)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.products.count <= 8, "Should receive at most 8 products")
        #expect(result.total >= 0, "Total should be non-negative")
        
        // Verify all products are valid
        for product in result.products {
            #expect(product.id > 0, "Product ID should be positive")
            #expect(!product.title.isEmpty, "Product title should not be empty")
        }
    }
    
    // MARK: - PostRepository Continuation Tests
    
    @Test
    func testPostRepositoryAddProductWithContinuation() async throws {
        let repository = PostRepositoryImp(remoteDataSource: PostRemoteDataSource())
        let title = "Repository Test Product"
        
        let result: ProductModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = repository.addProduct(title: title)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.id > 0, "Product ID should be positive")
        #expect(!result.title.isEmpty, "Product title should not be empty")
        #expect(result.stock >= 0, "Stock should be non-negative")
    }
    
    // MARK: - FetchProductsUseCase Continuation Tests
    
    @Test
    func testFetchProductsUseCaseWithContinuation() async throws {
        let useCase = FetchProductsUseCase()
        
        let result: WelcomeModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = useCase.execute(limit: 6, skip: 0)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.products.count <= 6, "Should receive at most 6 products")
        #expect(result.total >= 0, "Total should be non-negative")
        
        // Verify product data integrity
        for product in result.products {
            #expect(product.id > 0, "Product ID should be positive")
            #expect(!product.title.isEmpty, "Product title should not be empty")
            #expect(!product.description.isEmpty, "Product description should not be empty")
            #expect(product.price >= 0, "Product price should be non-negative")
            #expect(product.rating >= 0 && product.rating <= 5, "Rating should be between 0 and 5")
        }
    }
    
    // Test arguments for use case pagination
    static let useCasePaginationParams: [(limit: Int, skip: Int)] = [
        (limit: 3, skip: 0),
        (limit: 3, skip: 3),
        (limit: 3, skip: 6),
        (limit: 10, skip: 0),
    ]
    
    @Test(arguments: useCasePaginationParams)
    func testFetchProductsUseCasePagination(limit: Int, skip: Int) async throws {
        let useCase = FetchProductsUseCase()
        
        let result: WelcomeModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = useCase.execute(limit: limit, skip: skip)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.products.count <= limit, "Products count should not exceed limit")
        #expect(result.total >= 0, "Total should be non-negative")
    }
    
    // MARK: - CreatePostUseCase Continuation Tests
    
    @Test
    func testCreatePostUseCaseWithContinuation() async throws {
        let useCase = CreatePostUseCase()
        let title = "Use Case Test Product"
        
        let result: ProductModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = useCase.execute(title: title)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.id > 0, "Product ID should be positive")
        #expect(!result.title.isEmpty, "Product title should not be empty")
        #expect(result.price >= 0, "Product price should be non-negative")
    }
    
    // Test arguments for different titles in use case
    static let useCaseTitles: [String] = [
        "Title 1",
        "Title 2",
        "Title with Special Chars !@#",
    ]
    
    @Test(arguments: useCaseTitles)
    func testCreatePostUseCaseWithDifferentTitles(title: String) async throws {
        let useCase = CreatePostUseCase()
        
        let result: ProductModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = useCase.execute(title: title)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        #expect(result.id > 0, "Product ID should be positive")
        #expect(!result.title.isEmpty, "Product title should not be empty")
    }
    
    // MARK: - Error Handling Continuation Tests
    
    @Test
    func testAPIClientErrorHandlingWithContinuation() async throws {
        // Test with invalid endpoint (this should fail)
        let invalidEndpoint = APIEndpoint(
            path: "/invalid/endpoint",
            method: .GET,
            headers: ["Content-Type": "application/json"],
            body: nil
        )
        
        do {
            let _: WelcomeDTO = try await withCheckedThrowingContinuation { continuation in
                var cancellable: AnyCancellable?
                cancellable = APIClient.shared.request(invalidEndpoint)
                    .sink(
                        receiveCompletion: { completion in
                            if case .failure(let error) = completion {
                                continuation.resume(throwing: error)
                            }
                            _ = cancellable
                        },
                        receiveValue: { value in
                            continuation.resume(returning: value)
                            _ = cancellable
                        }
                    )
                
                _ = cancellable
            }
            
            // If we reach here, the test should fail
            Issue.record("Expected error but received success")
        } catch {
            // Expected error - verify it's a valid error type
            #expect(error is URLError || error is DecodingError,
                   "Error should be URLError or DecodingError")
        }
    }
    
    // MARK: - Concurrent Continuation Tests
    
    @Test
    func testConcurrentProductFetchesWithContinuation() async throws {
        let dataSource = ProductRemoteDataSource()
        
        // Fetch multiple products concurrently
        async let result1: WelcomeModel = withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = dataSource.fetchProducts(limit: 2, skip: 0)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            _ = cancellable
        }
        
        async let result2: WelcomeModel = withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = dataSource.fetchProducts(limit: 2, skip: 2)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            _ = cancellable
        }
        
        let (first, second) = try await (result1, result2)
        
        // Verify both results
        #expect(first.products.count <= 2, "First result should have at most 2 products")
        #expect(second.products.count <= 2, "Second result should have at most 2 products")
        #expect(first.total == second.total, "Both results should have the same total")
    }
    
    // MARK: - Data Mapping Continuation Tests
    
    @Test
    func testProductDTOToModelMappingWithContinuation() async throws {
        let dataSource = ProductRemoteDataSource()
        
        let result: WelcomeModel = try await withCheckedThrowingContinuation { continuation in
            var cancellable: AnyCancellable?
            cancellable = dataSource.fetchProducts(limit: 1, skip: 0)
                .sink(
                    receiveCompletion: { completion in
                        if case .failure(let error) = completion {
                            continuation.resume(throwing: error)
                        }
                        _ = cancellable
                    },
                    receiveValue: { value in
                        continuation.resume(returning: value)
                        _ = cancellable
                    }
                )
            
            _ = cancellable
        }
        
        // Verify that DTO to Model mapping worked correctly
        if let product = result.products.first {
            #expect(product.id > 0, "Mapped product should have valid ID")
            #expect(!product.title.isEmpty, "Mapped product should have non-empty title")
            #expect(product.description.count >= 0, "Description should be mapped (can be empty)")
            #expect(product.price >= 0, "Price should be mapped and non-negative")
            #expect(product.rating >= 0, "Rating should be mapped and non-negative")
            #expect(product.stock >= 0, "Stock should be mapped and non-negative")
        }
    }
}
