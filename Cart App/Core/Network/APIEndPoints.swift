//
//  APIEndPoints.swift
//  Cart App
//
//  Created by Faizan Akbar on 12/02/2025.
//

import Foundation

enum HTTPMethod: String {
    case GET, POST, PUT, DELETE
}

struct APIEndpoint {
    let path: String
    let method: HTTPMethod
    let headers: [String: String]
    let body: [String: Any]?
    let baseURL: String
    
    init(path: String, method: HTTPMethod, headers: [String: String], body: [String: Any]?, baseURL: String = "https://dummyjson.com") {
        self.path = path
        self.method = method
        self.headers = headers
        self.body = body
        self.baseURL = baseURL
    }
    
    var url: URL {
        return URL(string: "\(baseURL)\(path)")!
    }

    static func getProducts(limit: Int = 4, skip: Int = 0) -> APIEndpoint {
        return APIEndpoint(
            path: "/products?limit=\(limit)&skip=\(skip)",
            method: .GET,
            headers: ["Content-Type": "application/json"],
            body: nil
        )
    }
    
    static func addProduct(title: String) -> APIEndpoint {
        return APIEndpoint(
            path: "/products/add",
            method: .POST,
            headers: ["Content-Type": "application/json"],
            body: ["title": title],
            baseURL: "https://dummyjson.com"
        )
    }

//    static func getProductDetails(id: Int) -> APIEndpoint {
//        return APIEndpoint(
//            path: "/products/\(id)",
//            method: .GET,
//            headers: ["Content-Type": "application/json"],
//            body: nil
//        )
//    }
}
