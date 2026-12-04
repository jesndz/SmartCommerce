# SmartCommerce – Updated Flutter Prototype

This package is based on the original `FINALS_MAD3C.zip` Flutter project. The existing marketplace screens, product data, cart flow, product details, and local demo authentication are retained.

## Updated opening experience

1. **Splash screen** – displays the approved SmartCommerce logo on a navy/blue/violet gradient with a short fade/scale entrance and loading indicator.
2. **Login screen** – displays the same full logo, email/password validation, password visibility toggle, and a Create Account link.
3. **Registration screen** – reuses the SmartCommerce logo and retains the existing registration form.
4. **Dashboard** – successful login transitions to the existing `DashboardScreen`; a compact SmartCommerce symbol is now shown in the app bar.
5. **Dynamic Catalog** – the drawer opens a dedicated `DynamicCatalogScreen` using `ListView.builder` and the same `LocalData.products` list used by the dashboard grid.

Logout continues to use the existing drawer action and returns the user to the login screen.

## Run the project

1. Install Flutter and the platform toolchain required for your target (Android Studio for Android, Xcode for iOS/macOS, or Chrome for web).
2. Extract this ZIP.
3. Open the `smartcommerce` folder in Android Studio or VS Code.
4. Run:

   ```bash
   flutter pub get
   flutter run
   ```

5. To run in Chrome:

   ```bash
   flutter run -d chrome
   ```

## Demo account

The original local data includes these demo users:

- `maano@smartcommerce.com` / `password123`
- `paz@smartcommerce.com` / `password123`

You can also register an account from the Create Account screen. In this prototype, user records are held in in-memory local data; they are not backed by a server or persistent database.

## Branding assets

- `assets/branding/smartcommerce_logo.png` – approved full logo used on splash, login, and registration screens.
- `assets/branding/smartcommerce_mark.png` – icon crop used in the dashboard app bar.

## Course requirement coverage

- Dashboard product cards use `GridView.builder`.
- Dynamic Catalog uses `ListView.builder` with the shared local product data.
- Drawer navigation and `Navigator.push` are used for screen navigation.
- Cart changes are reflected with `setState()` in the relevant screens.
- Cart additions and quantity updates are checked against product stock.
- See `TECHNICAL_DOCUMENTATION.md` for the seven-section report draft and UML class diagram. Replace its screenshot placeholders with actual screenshots captured from the running app.

## Prototype limitations

Authentication is demonstration-only and is not production-grade. The original sample product catalog is retained as supplied in the source ZIP; this update does not migrate the catalog to digital downloads or implement real payment processing, backend accounts, or secure credential storage.

## Notes on verification

The updated source and asset references were reviewed, the ZIP was checked for integrity, and the `pubspec.yaml` structure was parsed. A Flutter build/analyzer run was not possible in this environment because the Flutter/Dart SDK is not installed. Please run `flutter pub get` and `flutter analyze` locally before presenting or submitting the app.


## Publish with GitHub Pages (no local Flutter setup required)

This ZIP includes `.github/workflows/deploy.yml`. GitHub Actions installs Flutter, builds the browser version in GitHub's cloud, and publishes it automatically. You do **not** need Flutter or Dart installed on your laptop.

### First-time setup

1. Create or sign in to a GitHub account: https://github.com/.
2. Create a **public** repository named `smartcommerce` (or choose another name).
3. Extract this ZIP and upload **all contents**, keeping the top-level `smartcommerce/` folder and `.github/` folder in the repository root. The workflow expects the Flutter project to remain inside `smartcommerce/`. Include hidden folders such as `.github`.
4. In the repository, open **Settings → Pages**. Under **Build and deployment → Source**, select **GitHub Actions**.
5. Open **Actions** and wait for **Build and deploy SmartCommerce to GitHub Pages** to finish successfully.
6. Your site URL will be `https://YOUR-GITHUB-USERNAME.github.io/REPOSITORY-NAME/`. For a repository named `smartcommerce`, this becomes `https://YOUR-GITHUB-USERNAME.github.io/smartcommerce/`.

### Updating the site

Commit or upload changes to the `main` branch. GitHub Actions will rebuild and redeploy automatically.

### Notes

- The build runs on GitHub's servers; local Flutter/Dart setup is not required.
- GitHub Pages hosts static files. The app's current authentication and data remain demonstration-only and are not secured by hosting.
- First deployment can take several minutes. GitHub displays the published address under **Settings → Pages** and in the deployment job.

## Storefront refinements (2.1)
- Product sorting by featured order, price, rating, and name.
- More compact product cards with stock availability indicators.
- Quick-add is disabled when an item is out of stock.


## Storefront additions (2.2)
- Expanded the sample catalog from 21 to 27 products, with six new bundled product photos.
- Checkout now displays a SmartCommerce-branded thank-you confirmation with the logo, item count, and order total.
- The confirmation's Continue Shopping button clears the completed cart and returns to the storefront.

## SmartCommerce — refreshed concept design

This revision introduces a bold editorial marketplace direction while preserving the Flutter/Dart application architecture and course requirements:

- Dashboard product discovery remains powered by `GridView.builder`.
- Dynamic Catalog remains powered by `ListView.builder` and the same `LocalData.products` list.
- User Array authentication, Drawer navigation, `Navigator.push`, and `setState()` remain in place.
- Cart data remains `Map<String, CartItem>` with stock-aware create/read/update/delete operations.
- Responsive product grid breakpoints adapt to phone, tablet, and desktop widths.
- Checkout now presents a branded SmartCommerce thank-you confirmation with the order item count and total. It is a demonstration checkout and does not process payments.
- Product records and their bundled images are retained.

The app continues to use local in-memory data. User registrations and cart data may reset after a browser refresh or app restart.
