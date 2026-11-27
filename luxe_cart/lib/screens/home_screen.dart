import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController searchController =
      TextEditingController();

  final List<Product> products = [
    Product(
      name: 'Wireless Headphones',
      image: 'assets/images/headphones.jpg',
      price: 2499,
      rating: 4.8,
      category: 'Tech',
    ),

    Product(
      name: 'Smart Watch',
      image: 'assets/images/smartwatch.jpg',
      price: 3999,
      rating: 4.6,
      category: 'Tech',
    ),

    Product(
      name: 'Classic Sneakers',
      image: 'assets/images/sneakers.jpg',
      price: 2799,
      rating: 4.7,
      category: 'Fashion',
    ),

    Product(
      name: 'Premium Backpack',
      image: 'assets/images/backpack.jpg',
      price: 1899,
      rating: 4.5,
      category: 'Fashion',
    ),

    Product(
      name: 'Digital Camera',
      image: 'assets/images/camera.jpg',
      price: 29999,
      rating: 4.9,
      category: 'Tech',
    ),

    Product(
      name: 'Classic Sunglasses',
      image: 'assets/images/sunglasses.jpg',
      price: 1499,
      rating: 4.4,
      category: 'Fashion',
    ),
  ];

  final List<Product> cart = [];

  String selectedCategory = 'All';
  String searchText = '';

  // Filter products
  List<Product> get filteredProducts {

    return products.where((product) {

      final categoryMatch =
          selectedCategory == 'All' ||
          product.category == selectedCategory;

      final searchMatch =
          product.name
              .toLowerCase()
              .contains(searchText.toLowerCase());

      return categoryMatch && searchMatch;

    }).toList();
  }

  // Add product to cart
  void addToCart(Product product) {

    setState(() {
      cart.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${product.name} added to cart',
        ),
        backgroundColor: const Color(0xFF9C6BFF),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  // Cart bottom sheet
  void showCart() {

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF191622),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      builder: (context) {

        return Padding(
          padding: const EdgeInsets.all(22),

          child: SizedBox(
            height: 450,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    const Text(
                      'Your Cart',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      '${cart.length} items',
                      style: const TextStyle(
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                if (cart.isEmpty)

                  const Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        children: [

                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 70,
                            color: Colors.white30,
                          ),

                          SizedBox(height: 15),

                          Text(
                            'Your cart is empty',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )

                else

                  Expanded(
                    child: ListView.builder(
                      itemCount: cart.length,

                      itemBuilder:
                          (context, index) {

                        final product =
                            cart[index];

                        return Container(
                          margin:
                              const EdgeInsets.only(
                            bottom: 12,
                          ),

                          padding:
                              const EdgeInsets.all(10),

                          decoration:
                              BoxDecoration(
                            color:
                                const Color(0xFF24202F),

                            borderRadius:
                                BorderRadius.circular(
                              18,
                            ),
                          ),

                          child: Row(
                            children: [

                              ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(
                                  12,
                                ),

                                child: Image.asset(
                                  product.image,
                                  height: 60,
                                  width: 60,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                  children: [

                                    Text(
                                      product.name,
                                      style:
                                          const TextStyle(
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      '₹${product.price.toStringAsFixed(0)}',
                                      style:
                                          const TextStyle(
                                        color:
                                            Color(0xFFB58CFF),
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              IconButton(
                                onPressed: () {

                                  setState(() {
                                    cart.removeAt(index);
                                  });

                                  Navigator.pop(context);
                                },

                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor:
            const Color(0xFF0E0C15),

        elevation: 0,

        titleSpacing: 20,

        title: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              'LuxeCart',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              'Discover something you love',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.5),
              ),
            ),
          ],
        ),

        actions: [

          Padding(
            padding:
                const EdgeInsets.only(right: 15),

            child: Stack(
              children: [

                IconButton(
                  onPressed: showCart,

                  icon: const Icon(
                    Icons.shopping_bag_outlined,
                    size: 28,
                  ),
                ),

                if (cart.isNotEmpty)

                  Positioned(
                    right: 5,
                    top: 3,

                    child: Container(
                      padding:
                          const EdgeInsets.all(5),

                      decoration:
                          const BoxDecoration(
                        color:
                            Color(0xFF9C6BFF),
                        shape: BoxShape.circle,
                      ),

                      child: Text(
                        '${cart.length}',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),

      body: SafeArea(

        child: Column(
          children: [

            // Search Bar
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                20,
                15,
                20,
                10,
              ),

              child: Container(

                decoration:
                    BoxDecoration(
                  color:
                      const Color(0xFF191622),

                  borderRadius:
                      BorderRadius.circular(18),

                  border: Border.all(
                    color:
                        Colors.white.withOpacity(
                      0.06,
                    ),
                  ),
                ),

                child: TextField(

                  controller:
                      searchController,

                  onChanged: (value) {

                    setState(() {
                      searchText = value;
                    });
                  },

                  decoration:
                      const InputDecoration(

                    hintText:
                        'Search products...',

                    hintStyle:
                        TextStyle(
                      color: Colors.white38,
                    ),

                    prefixIcon:
                        Icon(
                      Icons.search,
                      color:
                          Color(0xFF9C6BFF),
                    ),

                    border:
                        InputBorder.none,

                    contentPadding:
                        EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                  ),
                ),
              ),
            ),

            // Category buttons
            SizedBox(
              height: 55,

              child: ListView(
                scrollDirection:
                    Axis.horizontal,

                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                children: [

                  categoryButton('All'),
                  categoryButton('Tech'),
                  categoryButton('Fashion'),
                ],
              ),
            ),

            // Heading
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                20,
                8,
                20,
                15,
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  const Text(
                    'Featured Products',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    '${filteredProducts.length} items',
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            // Product Grid
            Expanded(

              child: filteredProducts.isEmpty

                  ? const Center(
                      child: Text(
                        'No products found',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 17,
                        ),
                      ),
                    )

                  : GridView.builder(

                      padding:
                          const EdgeInsets.fromLTRB(
                        20,
                        0,
                        20,
                        20,
                      ),

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.63,
                      ),

                      itemCount:
                          filteredProducts.length,

                      itemBuilder:
                          (context, index) {

                        return ProductCard(

                          product:
                              filteredProducts[index],

                          onAdd: () {
                            addToCart(
                              filteredProducts[index],
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // Category button
  Widget categoryButton(String category) {

    final isSelected =
        selectedCategory == category;

    return GestureDetector(

      onTap: () {

        setState(() {
          selectedCategory = category;
        });
      },

      child: AnimatedContainer(

        duration:
            const Duration(milliseconds: 250),

        margin:
            const EdgeInsets.only(right: 10),

        padding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),

        decoration:
            BoxDecoration(

          color: isSelected
              ? const Color(0xFF9C6BFF)
              : const Color(0xFF191622),

          borderRadius:
              BorderRadius.circular(25),

          border: Border.all(
            color: isSelected
                ? const Color(0xFF9C6BFF)
                : Colors.white.withOpacity(0.07),
          ),
        ),

        child: Center(

          child: Text(
            category,

            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.white60,

              fontWeight: isSelected
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}