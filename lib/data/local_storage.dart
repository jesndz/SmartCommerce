import '../models/user_model.dart';
import '../models/product_model.dart';
import '../models/cart_item_model.dart';

class LocalData {
  // Static Array serving as our temporary Database for Users
  static List<User> registeredUsers = [
    User(
      fullName: "Eric Jae Maano",
      email: "maano@smartcommerce.com",
      password: "password123",
    ),
    User(
      fullName: "Dyan Krisna Ken Paz",
      email: "paz@smartcommerce.com",
      password: "password123",
    ),
  ];

  // Static Array for Products (20+ items)
  static List<Product> products = [
    Product(
      id: "1",
      name: "Smart Watch Pro",
      description:
          "Advanced fitness tracking, heart rate monitor, and GPS enabled smartwatch.",
      price: 4999.99,
      category: "Electronics",
      imageUrl: "assets/images/product_01.jpg",
      rating: 4.7,
      stockQuantity: 30,
    ),
    Product(
      id: "2",
      name: "Laptop Backpack",
      description:
          "Water-resistant laptop backpack with USB charging port and multiple compartments.",
      price: 1299.99,
      category: "Accessories",
      imageUrl: "assets/images/product_02.jpg",
      rating: 4.3,
      stockQuantity: 100,
    ),
    Product(
      id: "3",
      name: "Wireless Mouse",
      description:
          "Ergonomic wireless mouse with precision tracking and adjustable DPI.",
      price: 599.99,
      category: "Electronics",
      imageUrl: "assets/images/product_03.jpg",
      rating: 4.4,
      stockQuantity: 75,
    ),
    Product(
      id: "4",
      name: "USB-C Hub",
      description:
          "7-in-1 USB-C hub with HDMI, USB 3.0, SD card reader, and power delivery.",
      price: 1899.99,
      category: "Electronics",
      imageUrl: "assets/images/product_04.jpg",
      rating: 4.6,
      stockQuantity: 40,
    ),
    Product(
      id: "5",
      name: "Portable Power Bank",
      description:
          "20000mAh high-capacity power bank with fast charging and dual USB ports.",
      price: 1499.99,
      category: "Electronics",
      imageUrl: "assets/images/product_05.jpg",
      rating: 4.8,
      stockQuantity: 60,
    ),
    Product(
      id: "6",
      name: "Mechanical Keyboard",
      description:
          "RGB backlit mechanical keyboard with blue switches and programmable keys.",
      price: 3299.99,
      category: "Electronics",
      imageUrl: "assets/images/product_06.jpg",
      rating: 4.5,
      stockQuantity: 25,
    ),
    Product(
      id: "7",
      name: "Webcam HD Pro",
      description:
          "1080p HD webcam with auto-focus and built-in noise reduction microphone.",
      price: 2199.99,
      category: "Electronics",
      imageUrl: "assets/images/product_07.jpg",
      rating: 4.2,
      stockQuantity: 35,
    ),
    Product(
      id: "8",
      name: "Phone Stand",
      description:
          "Adjustable aluminum phone stand compatible with all smartphone models.",
      price: 399.99,
      category: "Accessories",
      imageUrl: "assets/images/product_08.jpg",
      rating: 4.1,
      stockQuantity: 150,
    ),
    Product(
      id: "9",
      name: "Bluetooth Speaker",
      description:
          "Portable waterproof Bluetooth speaker with 360-degree sound and deep bass.",
      price: 1799.99,
      category: "Electronics",
      imageUrl: "assets/images/product_09.jpg",
      rating: 4.6,
      stockQuantity: 45,
    ),
    Product(
      id: "10",
      name: "Laptop Cooling Pad",
      description:
          "Ultra-quiet laptop cooling pad with 6 fans and adjustable height settings.",
      price: 899.99,
      category: "Accessories",
      imageUrl: "assets/images/product_10.jpg",
      rating: 4.0,
      stockQuantity: 80,
    ),
    Product(
      id: "11",
      name: "HDMI Cable 4K",
      description:
          "Premium 4K HDMI cable with gold-plated connectors and braided nylon jacket.",
      price: 499.99,
      category: "Accessories",
      imageUrl: "assets/images/product_11.jpg",
      rating: 4.3,
      stockQuantity: 200,
    ),
    Product(
      id: "12",
      name: "Desk Lamp LED",
      description:
          "Smart LED desk lamp with wireless charging base and adjustable color temperature.",
      price: 1599.99,
      category: "Home Office",
      imageUrl: "assets/images/product_12.jpg",
      rating: 4.7,
      stockQuantity: 55,
    ),
    Product(
      id: "13",
      name: "Cable Management Box",
      description:
          "Large cable management box to hide power strips and organize cords.",
      price: 699.99,
      category: "Accessories",
      imageUrl: "assets/images/product_13.jpg",
      rating: 4.2,
      stockQuantity: 90,
    ),
    Product(
      id: "14",
      name: "Screen Cleaner Kit",
      description:
          "Professional screen cleaning kit with microfiber cloth and cleaning solution.",
      price: 299.99,
      category: "Accessories",
      imageUrl: "assets/images/product_14.jpg",
      rating: 4.4,
      stockQuantity: 120,
    ),
    Product(
      id: "15",
      name: "Laptop Stand Adjustable",
      description:
          "Ergonomic aluminum laptop stand with adjustable height and angle.",
      price: 1199.99,
      category: "Accessories",
      imageUrl: "assets/images/product_15.jpg",
      rating: 4.5,
      stockQuantity: 70,
    ),
    Product(
      id: "16",
      name: "Wireless Charger Pad",
      description:
          "Fast wireless charging pad compatible with all Qi-enabled devices.",
      price: 799.99,
      category: "Electronics",
      imageUrl: "assets/images/product_16.jpg",
      rating: 4.3,
      stockQuantity: 85,
    ),
    Product(
      id: "17",
      name: "USB Flash Drive 128GB",
      description:
          "High-speed USB 3.0 flash drive with 128GB storage capacity.",
      price: 599.99,
      category: "Electronics",
      imageUrl: "assets/images/product_17.jpg",
      rating: 4.1,
      stockQuantity: 110,
    ),
    Product(
      id: "18",
      name: "Monitor Light Bar",
      description:
          "Screen light bar with auto-dimming and adjustable color temperature.",
      price: 2499.99,
      category: "Home Office",
      imageUrl: "assets/images/product_18.jpg",
      rating: 4.6,
      stockQuantity: 40,
    ),
    Product(
      id: "19",
      name: "Gaming Mouse Pad XL",
      description:
          "Extended gaming mouse pad with stitched edges and non-slip base.",
      price: 449.99,
      category: "Gaming",
      imageUrl: "assets/images/product_19.jpg",
      rating: 4.4,
      stockQuantity: 95,
    ),
    Product(
      id: "20",
      name: "Noise Cancelling Earbuds",
      description:
          "True wireless earbuds with active noise cancellation and transparency mode.",
      price: 3999.99,
      category: "Electronics",
      imageUrl: "assets/images/product_20.jpg",
      rating: 4.8,
      stockQuantity: 30,
    ),
    Product(
      id: "21",
      name: "Tablet Stand",
      description:
          "Adjustable tablet stand compatible with iPad and Android tablets.",
      price: 699.99,
      category: "Accessories",
      imageUrl: "assets/images/product_21.jpg",
      rating: 4.2,
      stockQuantity: 65,
    ),
    Product(
      id: "22",
      name: "RGB Gaming Headset",
      description:
          "Over-ear gaming headset with soft cushions, a clear microphone, and colorful RGB lighting.",
      price: 1899.99,
      category: "Gaming",
      imageUrl: "assets/images/product_22_gaming_headset.jpg",
      rating: 4.7,
      stockQuantity: 42,
    ),
    Product(
      id: "23",
      name: "Wireless Gaming Controller",
      description:
          "Comfortable wireless controller with responsive buttons and dual analog sticks.",
      price: 1599.99,
      category: "Gaming",
      imageUrl: "assets/images/product_23_wireless_controller.jpg",
      rating: 4.6,
      stockQuantity: 38,
    ),
    Product(
      id: "24",
      name: "Portable SSD 1TB",
      description:
          "Compact high-speed 1TB solid-state drive for backing up photos, videos, and files.",
      price: 4299.99,
      category: "Electronics",
      imageUrl: "assets/images/product_24_portable_ssd.jpg",
      rating: 4.8,
      stockQuantity: 24,
    ),
    Product(
      id: "25",
      name: "Ergonomic Office Chair",
      description:
          "Breathable mesh office chair with adjustable height, armrests, and lumbar support.",
      price: 5499.99,
      category: "Home Office",
      imageUrl: "assets/images/product_25_ergonomic_chair.jpg",
      rating: 4.5,
      stockQuantity: 16,
    ),
    Product(
      id: "26",
      name: "LED Ring Light Kit",
      description:
          "Dimmable LED ring light with a phone holder and adjustable desktop tripod.",
      price: 999.99,
      category: "Accessories",
      imageUrl: "assets/images/product_26_ring_light.jpg",
      rating: 4.4,
      stockQuantity: 52,
    ),
    Product(
      id: "27",
      name: "Wireless Keyboard and Mouse",
      description:
          "Slim wireless keyboard and mouse combo for a clean and comfortable workspace.",
      price: 1399.99,
      category: "Home Office",
      imageUrl: "assets/images/product_27_wireless_keyboard.jpg",
      rating: 4.6,
      stockQuantity: 33,
    ),
  ];

  // Cart storage using Map<String, CartItem> - key is productId
  static Map<String, CartItem> cart = {};

  // Current logged in user
  static User? currentUser;

  // Cart CRUD Operations
  /// Adds [quantity] units only when the requested amount is within stock.
  /// Returns false when the product is unavailable or stock would be exceeded.
  static bool addToCart(Product product, {int quantity = 1}) {
    if (quantity < 1 || product.stockQuantity < 1) return false;

    final currentQuantity = cart[product.id]?.quantity ?? 0;
    if (currentQuantity + quantity > product.stockQuantity) return false;

    if (cart.containsKey(product.id)) {
      cart[product.id]!.quantity += quantity;
    } else {
      cart[product.id] = CartItem(product: product, quantity: quantity);
    }
    return true;
  }

  /// Updates quantity, removes the item at zero, and caps it at available stock.
  static void updateQuantity(String productId, int quantity) {
    final item = cart[productId];
    if (item == null) return;
    if (quantity <= 0) {
      cart.remove(productId);
    } else {
      item.quantity = quantity > item.product.stockQuantity
          ? item.product.stockQuantity
          : quantity;
    }
  }

  static void removeFromCart(String productId) {
    cart.remove(productId);
  }

  static void clearCart() {
    cart.clear();
  }

  static int getCartItemCount() {
    return cart.values.fold(0, (sum, item) => sum + item.quantity);
  }

  static double getCartTotal() {
    return cart.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // User Operations
  static bool registerUser(User user) {
    // Check if email already exists
    if (registeredUsers.any((u) => u.email == user.email)) {
      return false;
    }
    registeredUsers.add(user);
    return true;
  }

  static User? loginUser(String email, String password) {
    try {
      return registeredUsers.firstWhere(
        (u) => u.email == email && u.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  static void logoutUser() {
    currentUser = null;
  }

  // Search Products
  static List<Product> searchProducts(String query) {
    if (query.isEmpty) return products;
    return products
        .where(
          (p) =>
              p.name.toLowerCase().contains(query.toLowerCase()) ||
              p.description.toLowerCase().contains(query.toLowerCase()) ||
              p.category.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
