# iOS Cart App

An iOS application that fetches and displays products from [DummyJSON API](https://dummyjson.com/) using `UITableView` with pagination. The app follows MVVM architecture with Clean Architecture principles and uses `Combine` for API handling. Users can search for products by title, refresh the list with swipe-to-refresh, and view product details in a SwiftUI-based detail screen.

## Video Link
https://drive.google.com/file/d/19_JcUGkitVAcTtt7X_QhVZpPSz3RODHH/view?usp=sharing

## Features

- **Product Listing**: Displays a list of products using `UITableView`.
- **Pagination**: Fetches products in chunks to improve performance.
- **Search**: Users can search products by title.
- **Swipe to Refresh**: Allows users to refresh the product list.
- **Product Details**: Clicking a product navigates to a SwiftUI-based detail screen.

## Technologies Used

- **UIKit**: For building the main UI components.
- **SwiftUI**: Used for the product detail screen.
- **Combine**: For handling API calls reactively.
- **MVVM + Clean Architecture**: Ensures separation of concerns.
- **URLSession**: For networking.

## API Used

- **Base URL**: `https://dummyjson.com`
- **Endpoints**:
  - Get products: `GET /products?limit={limit}&skip={skip}`

## Installation

1. Clone the repository:
   ```sh
   git clone https://github.com/faiziakbr/Cart-App
   cd CartApp
   ```
2. Open `CartApp.xcodeproj` in Xcode.
3. Build and run the app on a simulator or device.
## How It Works

### Product Listing
- Fetches products using `Combine` and displays them in `UITableView`.
- Implements pagination to load more products when scrolling.

### Searching Products
- Uses the search API to filter products by title.

### Swipe to Refresh
- Pulling down on the list triggers a refresh of products.

### Product Details
- Tapping a product navigates to a SwiftUI view showing detailed information.

## Requirements

- iOS 15.6+
- Xcode 15+

## Testing

The project includes a comprehensive test suite using Swift Testing framework. The tests cover API endpoints, data sources, repositories, use cases, and async/await patterns using Combine continuations.

### Test Suite Overview

The test suite is organized into three main test files:

1. **Cart_AppTests.swift** - Product fetching and pagination tests
2. **APIEndpointAddProductTests.swift** - API endpoint construction and validation tests
3. **ContinuationTests.swift** - Async/await integration tests using Combine continuations

### Running Tests

To run the tests:

1. Open the project in Xcode
2. Press `Cmd + U` to run all tests
3. Or use the Test Navigator (`Cmd + 6`) to run individual test suites

### Test Coverage

#### 1. Cart_AppTests.swift

Tests the `ProductRemoteDataSource` for fetching products with various parameters and edge cases.

**Test Methods:**

- **`testFetchProductsWithParameters`** (Parametrized)
  - Tests product fetching with different `limit` and `skip` combinations
  - Validates:
    - Product count doesn't exceed the limit
    - Total count is non-negative
    - Product data integrity (ID, title, price, rating, stock)
  - Test cases: 7 different parameter combinations

- **`testFetchProductsEdgeCases`** (Parametrized)
  - Tests edge cases like zero limit, large limits, and large skip values
  - Validates behavior with boundary conditions
  - Test cases: 4 edge case scenarios

- **`testFetchProductsPagination`** (Parametrized)
  - Tests pagination scenarios with different page numbers and page sizes
  - Validates pagination consistency and data integrity
  - Test cases: 8 pagination scenarios

- **`testFetchProductsBoundaryValues`** (Parametrized)
  - Tests boundary values including minimum limit, large limit, first page, and large skip values
  - Validates boundary condition handling
  - Test cases: 4 boundary scenarios

**Total Test Cases:** 23 parametrized test executions

#### 2. APIEndpointAddProductTests.swift

Tests the `APIEndpoint.addProduct` endpoint construction and validation.

**Test Methods:**

- **`testAddProductBasicEndpoint`**
  - Tests basic endpoint creation with a valid title
  - Validates:
    - Correct path (`/products/add`)
    - HTTP method (POST)
    - Content-Type header
    - Request body contains title
    - Base URL and complete URL construction

- **`testAddProductWithDifferentTitles`** (Parametrized)
  - Tests endpoint creation with various title formats
  - Validates title preservation in request body
  - Test cases: 11 different title formats including:
    - Simple titles
    - Titles with spaces, numbers, special characters
    - Very long titles
    - Titles with newlines and tabs
    - Titles with leading/trailing spaces

- **`testAddProductWithEmptyTitle`**
  - Tests endpoint creation with an empty string title
  - Validates that empty titles are handled correctly

- **`testAddProductEndpointStructure`**
  - Tests endpoint structure consistency
  - Validates all required properties are set correctly
  - Validates URL components (scheme, host, path)

- **`testAddProductEndpointIndependence`**
  - Tests that multiple endpoint calls create independent instances
  - Validates that each endpoint maintains its own state

- **`testAddProductWithSpecialCharacters`** (Parametrized)
  - Tests endpoint creation with special characters and Unicode
  - Validates proper encoding and preservation of special characters
  - Test cases: 9 special character scenarios including:
    - Trademark symbols (™, ©, ®)
    - Chinese and Arabic characters
    - Emojis
    - Quotes (single and double)

- **`testAddProductURLConstruction`**
  - Tests URL construction edge cases
  - Validates URL components and query parameters

**Total Test Cases:** 1 basic test + 20 parametrized test executions

#### 3. ContinuationTests.swift

Tests async/await integration patterns using Combine continuations across the entire app architecture.

**Test Methods:**

**APIClient Tests:**
- **`testAPIClientRequestWithContinuation`**
  - Tests `APIClient.request` with continuation pattern
  - Validates product fetching with limit and skip parameters

- **`testAPIClientRequestAddProductWithContinuation`**
  - Tests adding a product through APIClient using continuation
  - Validates product creation response

- **`testAPIClientErrorHandlingWithContinuation`**
  - Tests error handling with invalid endpoints
  - Validates proper error propagation

**ProductRemoteDataSource Tests:**
- **`testProductRemoteDataSourceFetchProductsWithContinuation`**
  - Tests product fetching through data source layer
  - Validates DTO to Model mapping

- **`testProductRemoteDataSourceWithParameters`** (Parametrized)
  - Tests data source with different limit/skip combinations
  - Test cases: 4 parameter combinations

**PostRemoteDataSource Tests:**
- **`testPostRemoteDataSourceAddProductWithContinuation`**
  - Tests adding products through PostRemoteDataSource
  - Validates product model creation

- **`testPostRemoteDataSourceAddProductWithDifferentTitles`** (Parametrized)
  - Tests adding products with various titles
  - Test cases: 4 different title formats

**Repository Tests:**
- **`testProductRepositoryGetProductsWithContinuation`**
  - Tests product fetching through repository layer
  - Validates repository abstraction

- **`testPostRepositoryAddProductWithContinuation`**
  - Tests adding products through repository layer
  - Validates repository pattern implementation

**Use Case Tests:**
- **`testFetchProductsUseCaseWithContinuation`**
  - Tests product fetching through use case layer
  - Validates business logic and data integrity

- **`testFetchProductsUseCasePagination`** (Parametrized)
  - Tests pagination through use case layer
  - Test cases: 4 pagination scenarios

- **`testCreatePostUseCaseWithContinuation`**
  - Tests product creation through use case layer
  - Validates use case execution

- **`testCreatePostUseCaseWithDifferentTitles`** (Parametrized)
  - Tests use case with different product titles
  - Test cases: 3 different titles

**Advanced Tests:**
- **`testConcurrentProductFetchesWithContinuation`**
  - Tests concurrent product fetching
  - Validates thread safety and concurrent execution

- **`testProductDTOToModelMappingWithContinuation`**
  - Tests DTO to Model mapping correctness
  - Validates data transformation integrity

**Total Test Cases:** 10 individual tests + 11 parametrized test executions

### Test Architecture

The tests follow a layered testing approach:

1. **Unit Tests** - Test individual components in isolation
2. **Integration Tests** - Test component interactions
3. **Parametrized Tests** - Test multiple scenarios efficiently
4. **Async Tests** - Test async/await patterns with Combine continuations

### Testing Framework

- **Swift Testing** - Modern Swift testing framework
- **Combine** - For reactive programming and async operations
- **Parametrized Testing** - Using `@Test(arguments:)` for multiple test cases

### Test Data Validation

All tests validate:
- ✅ Data integrity (non-null, non-empty where required)
- ✅ Business rules (ratings 0-5, non-negative prices/stocks)
- ✅ API contract compliance (correct endpoints, methods, headers)
- ✅ Error handling (proper error propagation)
- ✅ Data mapping (DTO to Model transformation)
- ✅ Edge cases (boundary values, empty inputs, special characters)

### Continuous Integration

These tests are designed to run in CI/CD pipelines and can be executed via:
- Xcode command line: `xcodebuild test`
- Fastlane
- GitHub Actions
- Other CI/CD platforms

### Notes

- Tests make actual API calls to DummyJSON API (integration tests)
- Network connectivity is required for tests to pass
- Tests validate real API responses and data structures
- All tests use async/await patterns with Combine continuations for modern Swift concurrency

