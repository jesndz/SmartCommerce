# SmartCommerce — MAD Final Project Technical Documentation

> Draft based on the supplied SmartCommerce source ZIP and the instructor's *MAD Final Project: Technical Documentation Guide*. Replace the screenshot placeholders with screenshots captured from the running, updated application before submission.

## 1. Introduction

### Purpose
SmartCommerce is a Flutter-based e-commerce application prototype developed to demonstrate the fundamental mobile application development concepts covered in the course. It provides a local demonstration of browsing a product catalog, viewing product information, registering and signing in with demo accounts, and managing a shopping cart. It is an academic prototype, not a production commerce platform.

### Application name
**SmartCommerce — Your Digital Marketplace**

### Functionality
The application includes a splash screen, login and registration, a product dashboard with search and category filtering, a separate dynamic list catalog, product details, a shopping cart, and application/developer information pages. The dashboard uses a grid presentation while the Dynamic Catalog uses a list presentation backed by the same local product collection.

## 2. Features Overview

| Course concept | SmartCommerce implementation |
|---|---|
| Security/authentication lesson | Registration and login compare records in `List<User>` (`LocalData.registerUser` and `LocalData.loginUser`). This is demonstration-only authentication and does not provide secure password storage. |
| Dynamic catalog | Dashboard uses `GridView.builder`; `DynamicCatalogScreen` uses `ListView.builder`. Both read `LocalData.products`. |
| Navigation | `SideDrawer` provides navigation destinations; screens use `Navigator.push`, `pushReplacement`, and `pushAndRemoveUntil`. |
| State management | Stateful screens call `setState()` after local cart or filter changes. |
| Responsiveness | Dashboard uses `LayoutBuilder`; dashboard, product details, and cart also use screen dimensions/orientation to adapt layouts. |

## 3. User Interface (UI) Design

Include screenshots captured from the running updated application. The screenshots must show the actual application, not mockups.

| Required screen | Screenshot to insert | Description |
|---|---|---|
| Splash Screen | `[Insert actual Splash Screen screenshot]` | Displays the SmartCommerce branding and transitions to Login. |
| Login/Register | `[Insert actual Login and Registration screenshots]` | Validates required input and checks/registers users in the local User list. |
| Dashboard | `[Insert actual Dashboard screenshot]` | Displays searchable, filterable product cards in a responsive grid. |
| Product Details | `[Insert actual Product Details screenshot]` | Shows product information and quantity selection before adding to cart. |
| Shopping Cart | `[Insert actual Shopping Cart screenshot]` | Displays selected products, quantities, item totals, and cart total. |
| About Page | `[Insert actual About App screenshot]` | Provides application and privacy information. The developer information screen may be included as an additional screenshot. |

## 4. Data Architecture and Model Design

### Model classes

- **User** (`lib/models/user_model.dart`): `fullName`, `email`, and `password`.
- **Product** (`lib/models/product_model.dart`): `id`, `name`, `description`, `price`, `category`, `imageUrl`, `rating`, and `stockQuantity`.
- **CartItem** (`lib/models/cart_item_model.dart`): a `Product` reference and mutable `quantity`; `totalPrice` is calculated as product price multiplied by quantity.

### Data structures and relationships

- `List<User> registeredUsers` stores the local demo and newly registered users.
- `List<Product> products` is the shared product source for both catalog presentations.
- `Map<String, CartItem> cart` uses the product ID as its key, preventing duplicate cart entries for the same product.
- `User? currentUser` represents the currently signed-in user.
- One `CartItem` references one `Product`; the cart map can contain multiple cart items.

```mermaid
classDiagram
  class User {
    +String fullName
    +String email
    +String password
  }
  class Product {
    +String id
    +String name
    +String description
    +double price
    +String category
    +String imageUrl
    +double rating
    +int stockQuantity
  }
  class CartItem {
    +Product product
    +int quantity
    +double totalPrice
  }
  class LocalData {
    +List~User~ registeredUsers
    +List~Product~ products
    +Map~String, CartItem~ cart
    +User currentUser
    +addToCart(Product, quantity)
    +updateQuantity(productId, quantity)
    +removeFromCart(productId)
    +clearCart()
    +searchProducts(query)
    +registerUser(User)
    +loginUser(email, password)
  }
  CartItem --> Product : references
  LocalData o-- User : stores
  LocalData o-- Product : stores
  LocalData o-- CartItem : cart map
```

### CRUD operations

| Operation | Implementation | Description |
|---|---|---|
| Create | `LocalData.addToCart(product, quantity: ...)` | Adds a new cart entry or increases an existing quantity, subject to available stock. |
| Read | `LocalData.cart.values`, `getCartItemCount()`, `getCartTotal()` | Reads cart contents, quantity count, and total. |
| Update | `LocalData.updateQuantity(productId, quantity)` | Changes a cart quantity; zero or less removes the entry and positive values are capped at product stock. |
| Delete | `LocalData.removeFromCart(productId)` / `clearCart()` | Removes one item or empties the cart. |

### Search implementation
`LocalData.searchProducts(query)` filters the product list using case-insensitive matching against product name, description, and category. The dashboard and Dynamic Catalog apply category filtering to those search results.

### Storage limitation
The project intentionally uses local in-memory collections. User registrations and cart contents are not guaranteed to survive a browser refresh or application restart. No Firebase, SQLite, Hive, cloud database, or payment gateway is implemented.

## 5. Challenges and Solutions

The source archive does not contain a development issue log, so this section avoids claiming unverified historical incidents. The following are implementation considerations addressed in the current source update:

| Identified issue / consideration | Encountered during | Solution applied |
|---|---|---|
| The instructor requires both grid and list catalog demonstrations. | Requirement-to-source compliance review | Added a dedicated Dynamic Catalog screen using `ListView.builder`, sharing `LocalData.products` with the dashboard grid. |
| Cart quantities must not exceed product inventory. | Cart and product-detail flow review | Added stock-aware checks when adding quantities and capped cart quantity updates at the product's available stock. |
| Local storage can be mistaken for persistent storage. | Data architecture documentation | Explicitly documented that in-memory user/cart data may reset after refresh or restart. |

## 6. Conclusion and Future Enhancements

### Summary
SmartCommerce demonstrates a local e-commerce workflow using Flutter and Dart. It includes authentication screens, product browsing, product details, cart management, navigation, and responsive layouts. Its data structures and state updates are designed to make the course concepts visible in the implementation.

### Learning outcomes
The project provides practical examples of Dart model classes, lists and maps, builder-based list/grid rendering, form validation, navigation, stateful widgets, search/filter logic, and responsive UI composition.

### Future enhancements
The following are possible future improvements and are **not implemented features**:

- Firebase Authentication for managed user accounts.
- SQLite or Hive for persistent local storage.
- Payment Gateway API integration for real transactions.

## 7. References

- Flutter documentation: https://docs.flutter.dev/
- Dart documentation: https://dart.dev/guides
- Flutter API reference: https://api.flutter.dev/
- Material Design: https://m3.material.io/
- GitHub Actions documentation: https://docs.github.com/actions

> Confirm and add any additional learning materials actually consulted by the project team. Do not list resources that were not used.
