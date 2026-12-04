import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/product_model.dart';
import '../widgets/cart_badge.dart';
import '../widgets/product_list_item.dart';
import '../widgets/side_drawer.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _searchController = TextEditingController();
  List<Product> _filteredProducts = [];
  String _selectedCategory = 'All';
  String _sortOption = 'Featured';

  List<Product> _applySort(List<Product> products) {
    final sorted = List<Product>.from(products);
    switch (_sortOption) {
      case 'Price: Low to high':
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to low':
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Top rated':
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'Name: A to Z':
        sorted.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        break;
    }
    return sorted;
  }

  static const _categories = [
    'All',
    'Electronics',
    'Accessories',
    'Home Office',
    'Gaming',
  ];

  @override
  void initState() {
    super.initState();
    _filteredProducts = _applySort(LocalData.products);
  }

  void _filterProducts() {
    final results = LocalData.searchProducts(_searchController.text.trim());
    setState(() {
      _filteredProducts = _applySort(_selectedCategory == 'All'
          ? results
          : results.where((p) => p.category == _selectedCategory).toList());
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
      final results = LocalData.searchProducts(_searchController.text.trim());
      _filteredProducts = _applySort(category == 'All'
          ? results
          : results.where((p) => p.category == category).toList());
    });
  }

  void _navigateToProductDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(product: product),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  void _navigateToCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CartScreen()),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  void _addToCart(Product product) {
    final added = LocalData.addToCart(product);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(added
            ? '${product.name} added to your cart'
            : 'No more stock available for ${product.name}'),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'VIEW CART',
          onPressed: _navigateToCart,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int _columnsForWidth(double width) {
    if (width < 390) return 2;
    if (width < 650) return 2;
    if (width < 920) return 3;
    if (width < 1200) return 4;
    return 5;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(7),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: Image.asset(
              'assets/branding/smartcommerce_mark.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: const Text(
          'SmartCommerce',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -.3),
        ),
        actions: [
          CartBadge(
            itemCount: LocalData.getCartItemCount(),
            onTap: _navigateToCart,
          ),
          const SizedBox(width: 12),
        ],
      ),
      drawer: const SideDrawer(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = _columnsForWidth(constraints.maxWidth);
          final horizontalPadding = constraints.maxWidth < 600 ? 16.0 : 28.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1480),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      20,
                      horizontalPadding,
                      0,
                    ),
                    child: _buildWelcomeBanner(),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      18,
                      horizontalPadding,
                      12,
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (_) => _filterProducts(),
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: 'Search products, categories...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                tooltip: 'Clear search',
                                icon: const Icon(Icons.close_rounded),
                                onPressed: () {
                                  _searchController.clear();
                                  _filterProducts();
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 15,
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Color(0xFFE7E9F1),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Color(0xFF5555C9),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 46,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 9),
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        final selected = category == _selectedCategory;
                        return ChoiceChip(
                          label: Text(category),
                          selected: selected,
                          onSelected: (_) => _onCategorySelected(category),
                          showCheckmark: false,
                          backgroundColor: Colors.white,
                          selectedColor: const Color(0xFF292A78),
                          side: BorderSide(
                            color: selected
                                ? const Color(0xFF292A78)
                                : const Color(0xFFE4E6EF),
                          ),
                          labelStyle: TextStyle(
                            color: selected
                                ? Colors.white
                                : const Color(0xFF555B6E),
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 9),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      18,
                      horizontalPadding,
                      12,
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Explore products',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF20243A),
                              letterSpacing: -.4,
                            ),
                          ),
                        ),
                        Text(
                          '${_filteredProducts.length} items',
                          style: const TextStyle(
                            color: Color(0xFF777D90),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        PopupMenuButton<String>(
                          tooltip: 'Sort products',
                          initialValue: _sortOption,
                          onSelected: (value) {
                            setState(() {
                              _sortOption = value;
                              final results = LocalData.searchProducts(_searchController.text.trim());
                              final categoryResults = _selectedCategory == 'All'
                                  ? results
                                  : results.where((p) => p.category == _selectedCategory).toList();
                              _filteredProducts = _applySort(categoryResults);
                            });
                          },
                          itemBuilder: (context) => [
                            for (final option in ['Featured', 'Price: Low to high', 'Price: High to low', 'Top rated', 'Name: A to Z'])
                              PopupMenuItem<String>(value: option, child: Text(option)),
                          ],
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: const Color(0xFFE4E6EF)),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.sort_rounded, size: 16, color: Color(0xFF555B6E)),
                                SizedBox(width: 4),
                                Text('Sort', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF555B6E))),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: _filteredProducts.isEmpty
                        ? _buildEmptyState()
                        : GridView.builder(
                            padding: EdgeInsets.fromLTRB(
                              horizontalPadding,
                              2,
                              horizontalPadding,
                              24,
                            ),
                            itemCount: _filteredProducts.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              childAspectRatio: _cardAspectRatio(columns),
                            ),
                            itemBuilder: (context, index) {
                              final product = _filteredProducts[index];
                              return ProductListItem(
                                product: product,
                                onTap: () => _navigateToProductDetails(product),
                                onAddToCart: () => _addToCart(product),
                                isGrid: true,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: LocalData.getCartItemCount() > 0
          ? FloatingActionButton.extended(
              onPressed: _navigateToCart,
              backgroundColor: const Color(0xFF292A78),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.shopping_bag_outlined),
              label: Text(
                '₱${LocalData.getCartTotal().toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            )
          : null,
    );
  }

  double _cardAspectRatio(int columns) {
    if (columns == 2) return 0.88;
    if (columns == 3) return 0.90;
    if (columns == 4) return 0.92;
    return 0.94;
  }

  Widget _buildWelcomeBanner() {
    final firstName = (LocalData.currentUser?.fullName ?? 'Guest')
        .trim()
        .split(' ')
        .first;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF25266F), Color(0xFF5147B8), Color(0xFF7863D6)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF38358F).withAlpha(35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR EVERYDAY MARKETPLACE',
                  style: TextStyle(
                    color: Color(0xFFD8D5FF),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Hello, $firstName!',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -.5,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Find something you will love today.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(28),
              borderRadius: BorderRadius.circular(17),
              border: Border.all(color: Colors.white.withAlpha(35)),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: Colors.white,
              size: 29,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: const BoxDecoration(
                color: Color(0xFFECEBFA),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 38,
                color: Color(0xFF5147B8),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No products found',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF252942),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Try another search term or category.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF777D90)),
            ),
          ],
        ),
      ),
    );
  }
}
