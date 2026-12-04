# SmartCommerce 3.0 — Flutter Marketplace Prototype

SmartCommerce 3.0 is a Flutter/Dart e-commerce academic prototype. This revision applies a new editorial storefront design while retaining the existing project structure, 27 product records and bundled product images, local User Array authentication, drawer navigation, and cart CRUD logic.

## Design concept

The interface uses a midnight-ink, electric-blue, soft-lavender, and coral palette. It is designed as a modern editorial marketplace rather than a conventional plain product list.

- **Dashboard:** promotional feature panel, responsive product discovery grid, search, category chips, sorting, favorites, quick-add actions, and a live cart badge.
- **Dynamic Catalog:** dedicated `ListView.builder` view backed by the same `LocalData.products` collection as the dashboard grid.
- **Product Details:** large product presentation, rating, category, description, live stock indicator, quantity stepper, favorite toggle, and add-to-bag feedback.
- **Shopping Bag:** editable quantities, remove actions, empty state, item count, order total, and a demo checkout confirmation.
- **Authentication:** redesigned login and registration layouts with field validation and password visibility controls.
- **About screens:** refreshed application and privacy information, plus developer information.

## Course requirement coverage

| Requirement | Implementation |
|---|---|
| User Array authentication | `List<User>` in `lib/data/local_storage.dart` via `registerUser()` and `loginUser()` |
| Dynamic catalog | Dashboard uses `GridView.builder`; Dynamic Catalog uses `ListView.builder` |
| Navigation | `SideDrawer`, `Navigator.push`, `pushReplacement`, and `pushAndRemoveUntil` |
| State management | `setState()` updates search, filters, favorites, quantities, cart contents, and cart badge |
| Data structures | `List<User>`, `List<Product>`, `Map<String, CartItem>`, and `User? currentUser` |
| Cart CRUD | Add, read, update quantity, remove item, and clear cart; stock-aware validation |
| Responsiveness | `LayoutBuilder`, `MediaQuery`, responsive grid breakpoints, and constrained content widths |

## Run locally

1. Install the Flutter SDK and a supported development environment.
2. Extract the ZIP.
3. Open the extracted project folder (the folder containing `pubspec.yaml`) in VS Code or Android Studio.
4. Run:

   ```bash
   flutter pub get
   flutter run
   ```

5. For Flutter Web:

   ```bash
   flutter run -d chrome
   ```

## Demo accounts

- `maano@smartcommerce.com` / `password123`
- `paz@smartcommerce.com` / `password123`

You can also register a local demo account from the registration screen.

## Data and prototype limitations

This application uses local in-memory collections only. New user registrations and cart contents may reset after a page refresh or app restart. Authentication is demonstration-only; passwords are not securely stored. Checkout is a local demonstration and does not process payments or create a real order with a backend service. Do not enter real or sensitive personal information.

## GitHub Pages deployment

The repository includes `.github/workflows/deploy.yml`. Upload the **contents** of this project folder to the root of your GitHub repository, enable **Settings → Pages → Build and deployment → GitHub Actions**, and push to `main`. The workflow installs Flutter, builds the web app with the repository-specific base path, and deploys `build/web`.

## Validation note

The source structure, required builder widgets, data models, and bundled asset references were reviewed during this update. A Flutter analyzer/build/test run could not be performed in the current environment because the Flutter and Dart SDKs are unavailable. Before submission, run:

```bash
flutter pub get
flutter analyze
flutter test
flutter build web --release
```

Capture screenshots from the running app and insert them into `TECHNICAL_DOCUMENTATION.md`; mockups should not be used as evidence of the actual running application.
