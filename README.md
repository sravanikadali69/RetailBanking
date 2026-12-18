# Retail Banking App

A simple retail banking iOS application built using **Swift and SwiftUI** as part of an iOS technical assessment.

## Features

- Login with mock credentials.
- Fetch customer details from a REST API.
- Display customer information and bank account balances.
- Bottom navigation with Home, Payments, Cards, and Profile tabs.
- Logout and session reset.
- Loading and error handling for API requests.

**Mock Login Credentials**

- Username: `testuser`
- Password: `Password123`

## Architecture

The application follows **MVVM with Clean Architecture principles** to separate UI, business logic, and data responsibilities.

### Layers

- **Presentation:** SwiftUI views and ViewModels manage the UI and user interactions.
- **Domain:** Use cases and repository protocols contain business logic and define contracts.
- **Data:** Repository implementation, API models, and mock account data.
- **Core:** NetworkManager handles API communication using URLSession.

### Customer Data Flow

`HomeView → HomeViewModel → FetchCustomerUseCase → UserRepositoryProtocol → UserRepository → NetworkManager → API`

Dependency injection is implemented through initializers to improve testability and reduce coupling.

## Technologies and Libraries

- Swift
- SwiftUI
- URLSession
- async/await
- Codable
- Combine (`ObservableObject` and `@Published`)
- XCTest

No third-party libraries or external dependencies are required.

## API Integration

Customer details are fetched using:

`GET https://jsonplaceholder.typicode.com/users`

The first user returned by the API is used as the mock signed-in customer.

Bank account details are provided locally using mock data.

## Key Design Decisions

- SwiftUI was chosen for declarative UI development.
- MVVM separates UI rendering from presentation logic.
- Clean Architecture principles help separate business rules from data and UI layers.
- Repository protocols support dependency injection and mocking during unit testing.
- async/await provides straightforward asynchronous API handling.
- Bank account information is mocked because no banking API was provided.
- Login credentials are hardcoded for assessment purposes only.

## Build and Run Instructions

1. Clone the repository:

   `git clone <repository-url>`

2. Open `RetailBankingApp.xcodeproj` in Xcode.
3. Select an iOS Simulator or connected device.
4. Select the `RetailBankingApp` scheme.
5. Build and run using **Cmd + R**.
6. Log in using the mock credentials listed above.

## Running Unit Tests

1. Open the project in Xcode.
2. Select the `RetailBankingTests` scheme or test target.
3. Run tests using **Cmd + U**.

## Limitations

- Authentication is mocked and is not connected to a real banking authentication service.
- Customer details depend on the availability of the JSONPlaceholder API.
- Bank account balances and account information are static mock data.
- Payments and Cards screens are placeholders; actual transactions and card management are not implemented.
- No persistent session or secure token management is implemented.
- The application is intended for assessment and demonstration purposes, not production banking use.
