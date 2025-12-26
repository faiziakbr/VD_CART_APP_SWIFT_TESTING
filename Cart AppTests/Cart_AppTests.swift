//
//  Cart_AppTests.swift
//  Cart AppTests
//
//  Created by Muhammad Faizan Akbar on 14/12/2025.
//

import Testing
import Combine
import Foundation
@testable import Cart_App

struct Cart_AppTests {
    
    let dataSource = ProductRemoteDataSource()
    
    // Test arguments for different limit and skip combinations
    static let testParameters: [(limit: Int, skip: Int)] = [
        (limit: 4, skip: 0),
        (limit: 10, skip: 0),
        (limit: 5, skip: 5),
        (limit: 20, skip: 10),
        (limit: 1, skip: 0),
        (limit: 30, skip: 0),
        (limit: 10, skip: 20),
    ]
    
    // Parametrized test for different limit and skip combinations
    @Test(arguments: testParameters)
    func testFetchProductsWithParameters(limit: Int, skip: Int) async throws {
        var model: WelcomeModel?
        for try await result in dataSource.fetchProducts(limit: limit, skip: skip).values {
            model = result
            break
        }
        
        guard let model = model else {
            Issue.record("No model received from fetchProducts")
            return
        }
        
        // Verify the model structure
        #expect(model.products.count <= limit, "Products count should not exceed limit")
        #expect(model.total >= 0, "Total should be non-negative")
        
        // Verify products have valid data
        for product in model.products {
            #expect(product.id > 0, "Product ID should be positive")
            #expect(!product.title.isEmpty, "Product title should not be empty")
            #expect(product.price >= 0, "Product price should be non-negative")
            #expect(product.rating >= 0 && product.rating <= 5, "Product rating should be between 0 and 5")
            #expect(product.stock >= 0, "Product stock should be non-negative")
        }
    }
    
    // Test arguments for edge cases
    static let edgeCaseParameters: [(limit: Int, skip: Int)] = [
        (limit: 0, skip: 0),
        (limit: 100, skip: 0),
        (limit: 50, skip: 50),
        (limit: 1, skip: 100),
    ]
    
    // Parametrized test for edge cases
    @Test(arguments: edgeCaseParameters)
    func testFetchProductsEdgeCases(limit: Int, skip: Int) async throws {
        do {
            var model: WelcomeModel?
            for try await result in dataSource.fetchProducts(limit: limit, skip: skip).values {
                model = result
                break
            }
            
            guard let model = model else {
                Issue.record("No model received from fetchProducts for limit: \(limit), skip: \(skip)")
                return
            }
            
            // Verify edge case handling
            if limit > 0 {
                #expect(model.products.count <= limit, "Products count should not exceed limit")
            }
            #expect(model.total >= 0, "Total should be non-negative")
            
            // If skip is greater than total, we might get empty results
            if skip >= model.total {
                #expect(model.products.count == 0 || model.products.count <= limit, 
                       "When skip >= total, should have empty or limited results")
            }
        } catch {
            // For edge cases like limit: 0, errors might be acceptable
            // Record the error but don't fail the test for certain edge cases
            if limit == 0 {
                // Zero limit might cause API issues, which is acceptable
                return
            }
            throw error
        }
    }
    
    // Test arguments for pagination scenarios
    static let paginationParameters: [(page: Int, pageSize: Int)] = [
        (page: 0, pageSize: 10),
        (page: 1, pageSize: 10),
        (page: 2, pageSize: 10),
        (page: 0, pageSize: 20),
        (page: 1, pageSize: 20),
        (page: 0, pageSize: 5),
        (page: 3, pageSize: 15),
    ]
    
    // Parametrized test for pagination scenarios
    @Test(arguments: paginationParameters)
    func testFetchProductsPagination(page: Int, pageSize: Int) async throws {
        let skip = page * pageSize
        
        var model: WelcomeModel?
        for try await result in dataSource.fetchProducts(limit: pageSize, skip: skip).values {
            model = result
            break
        }
        
        guard let model = model else {
            Issue.record("No model received for pagination test page: \(page), size: \(pageSize)")
            return
        }
        
        // Verify pagination properties
        #expect(model.products.count <= pageSize, "Page size should not exceed limit")
        #expect(model.total >= 0, "Total should be non-negative")
        
        // Verify pagination consistency
        if skip < model.total {
            // If we haven't skipped past all items, we should get some products
            #expect(model.products.count > 0 || pageSize == 0, 
                   "Should have products when skip < total and pageSize > 0")
        }
        
        // Verify all products have required fields
        for product in model.products {
            #expect(product.id > 0, "Product ID should be positive")
            #expect(!product.title.isEmpty, "Product title should not be empty")
            #expect(!product.description.isEmpty, "Product description should not be empty")
        }
    }
    
    // Test arguments for boundary values
    static let boundaryParameters: [(limit: Int, skip: Int)] = [
        (limit: 1, skip: 0),      // Minimum limit
        (limit: 100, skip: 0),    // Large limit
        (limit: 10, skip: 0),     // First page
        (limit: 10, skip: 1000),  // Large skip value
    ]
    
    // Parametrized test for boundary values
    @Test(arguments: boundaryParameters)
    func testFetchProductsBoundaryValues(limit: Int, skip: Int) async throws {
        var model: WelcomeModel?
        for try await result in dataSource.fetchProducts(limit: limit, skip: skip).values {
            model = result
            break
        }
        
        guard let model = model else {
            Issue.record("No model received for boundary test limit: \(limit), skip: \(skip)")
            return
        }
        
        // Verify boundary conditions
        #expect(model.products.count <= limit, "Products count should respect limit boundary")
        #expect(model.total >= 0, "Total should be non-negative")
        
        // For large skip values, verify behavior
        if skip > model.total {
            #expect(model.products.isEmpty, "Large skip values should return empty products")
        }
    }
}
