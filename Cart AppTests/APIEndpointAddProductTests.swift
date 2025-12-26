//
//  APIEndpointAddProductTests.swift
//  Cart App
//
//  Created by Muhammad Faizan Akbar on 15/12/2025.
//

import Testing
import Foundation
@testable import Cart_App

struct APIEndpointAddProductTests {
    
    // Test basic endpoint creation with valid title
    @Test
    func testAddProductBasicEndpoint() {
        let title = "Test Product"
        let endpoint = APIEndpoint.addProduct(title: title)
        
        // Verify path
        #expect(endpoint.path == "/products/add", "Path should be /products/add")
        
        // Verify HTTP method
        #expect(endpoint.method == .POST, "Method should be POST")
        
        // Verify headers
        #expect(endpoint.headers["Content-Type"] == "application/json",
               "Content-Type header should be application/json")
        
        // Verify body contains title
        guard let body = endpoint.body else {
            Issue.record("Body should not be nil")
            return
        }
        
        #expect(body["title"] as? String == title,
               "Body should contain the provided title")
        
        // Verify base URL
        #expect(endpoint.baseURL == "https://dummyjson.com",
               "Base URL should be https://dummyjson.com")
        
        // Verify complete URL construction
        let expectedURL = URL(string: "https://dummyjson.com/products/add")
        #expect(endpoint.url == expectedURL,
               "URL should be correctly constructed")
    }
    
    // Test arguments for different title values
    static let titleTestCases: [String] = [
        "Simple Product",
        "Product with Spaces",
        "Product123",
        "Product-with-dashes",
        "Product_with_underscores",
        "Product@#$%",
        "Product with numbers 12345",
        "Very Long Product Title That Exceeds Normal Length Expectations And Tests How The Endpoint Handles Extended Strings",
        "Product\nWith\nNewlines",
        "Product\tWith\tTabs",
        "  Product with leading/trailing spaces  ",
    ]
    
    // Parametrized test for different title values
    @Test(arguments: titleTestCases)
    func testAddProductWithDifferentTitles(title: String) {
        let endpoint = APIEndpoint.addProduct(title: title)
        
        // Verify endpoint is created successfully
        #expect(endpoint.method == .POST, "Method should always be POST")
        #expect(endpoint.path == "/products/add", "Path should always be /products/add")
        
        // Verify body contains the exact title provided
        guard let body = endpoint.body else {
            Issue.record("Body should not be nil for title: \(title)")
            return
        }
        
        #expect(body["title"] as? String == title,
               "Body should contain the exact title provided: \(title)")
        
        // Verify URL is always correctly constructed
        let expectedURL = URL(string: "https://dummyjson.com/products/add")
        #expect(endpoint.url == expectedURL,
               "URL should be correctly constructed regardless of title")
    }
    
    // Test with empty string title
    @Test
    func testAddProductWithEmptyTitle() {
        let title = ""
        let endpoint = APIEndpoint.addProduct(title: title)
        
        #expect(endpoint.method == .POST, "Method should be POST")
        #expect(endpoint.path == "/products/add", "Path should be /products/add")
        
        guard let body = endpoint.body else {
            Issue.record("Body should not be nil even with empty title")
            return
        }
        
        #expect(body["title"] as? String == "",
               "Body should contain empty string title")
    }
    
    // Test endpoint structure consistency
    @Test
    func testAddProductEndpointStructure() {
        let endpoint = APIEndpoint.addProduct(title: "Test")
        
        // Verify all required properties are set
        #expect(!endpoint.path.isEmpty, "Path should not be empty")
        #expect(!endpoint.baseURL.isEmpty, "Base URL should not be empty")
        #expect(!endpoint.headers.isEmpty, "Headers should not be empty")
        #expect(endpoint.body != nil, "Body should not be nil")
        
        // Verify URL is valid (using properties compatible with iOS 15.6+)
        #expect(endpoint.url.scheme == "https", "URL scheme should be https")
        #expect(endpoint.url.host == "dummyjson.com", "URL host should be dummyjson.com")
        #expect(endpoint.url.path == "/products/add", "URL path should be /products/add")
    }
    
    // Test that multiple calls create independent endpoints
    @Test
    func testAddProductEndpointIndependence() {
        let endpoint1 = APIEndpoint.addProduct(title: "Product 1")
        let endpoint2 = APIEndpoint.addProduct(title: "Product 2")
        
        // Verify they are different instances
        #expect(endpoint1.path == endpoint2.path, "Paths should be the same")
        #expect(endpoint1.method == endpoint2.method, "Methods should be the same")
        #expect(endpoint1.baseURL == endpoint2.baseURL, "Base URLs should be the same")
        
        // Verify they have different body content
        guard let body1 = endpoint1.body,
              let body2 = endpoint2.body else {
            Issue.record("Both endpoints should have bodies")
            return
        }
        
        #expect(body1["title"] as? String == "Product 1",
               "First endpoint should have Product 1")
        #expect(body2["title"] as? String == "Product 2",
               "Second endpoint should have Product 2")
        #expect(body1["title"] as? String != body2["title"] as? String,
               "Endpoints should have different titles")
    }
    
    // Test with special characters and unicode
    static let specialCharacterTitles: [String] = [
        "Product™",
        "Product©",
        "Product®",
        "Product 中文",
        "Product العربية",
        "Product 🎉",
        "Product émojis 🚀📱💻",
        "Product with \"quotes\"",
        "Product with 'single quotes'",
    ]
    
    @Test(arguments: specialCharacterTitles)
    func testAddProductWithSpecialCharacters(title: String) {
        let endpoint = APIEndpoint.addProduct(title: title)
        
        guard let body = endpoint.body else {
            Issue.record("Body should not be nil for special character title")
            return
        }
        
        #expect(body["title"] as? String == title,
               "Body should preserve special characters: \(title)")
        
        // Verify URL is still valid even with special characters in body
        #expect(endpoint.url.scheme == "https",
               "URL should remain valid with special characters")
    }
    
    // Test URL construction edge cases
    @Test
    func testAddProductURLConstruction() {
        let endpoint = APIEndpoint.addProduct(title: "Test")
        let url = endpoint.url
        
        // Verify URL components (using properties compatible with iOS 15.6+)
        #expect(url.scheme == "https", "Scheme should be https")
        #expect(url.host == "dummyjson.com", "Host should be dummyjson.com")
        #expect(url.path == "/products/add", "Path should be /products/add")
        #expect(url.query == nil, "Query should be nil for POST endpoint")
    }
}
