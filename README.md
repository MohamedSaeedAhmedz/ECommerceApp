# ECommerceApp

A SwiftUI e-commerce app built with Clean Architecture.

## Features

- Firebase email and password authentication
- Product browsing from the Route E-Commerce API
- Categories and product lists
- Product details with size and color selection
- Search within the app screens
- Shopping cart
- Wishlist
- Account screen

## Architecture

The project follows a simple Clean Architecture structure:

- **Domain:** Entities, repository protocols, and use cases
- **Data:** DTOs and repository implementations
- **Presentation:** SwiftUI views and `@Observable` view models
- **Core:** Shared app code
- **App:** App entry point

## Technologies

- Swift
- SwiftUI
- Firebase Authentication
- URLSession
- AsyncImage
- MVVM with Clean Architecture

## API

Products and categories are loaded from the Route E-Commerce API:

`https://ecommerce.routemisr.com/api/v1/`
