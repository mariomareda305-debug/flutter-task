import 'package:flutter/material.dart';
import 'wishlist_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Nike Sportswear Club Fleece',
      'price': '\$99',
      'image': 'assets/images/hoodie.png',
      'liked': false,
    },
    {
      'name': 'Trail Running Jacket Nike Windrunner',
      'price': '\$99',
      'image': 'assets/images/sport_clash_top.png',
      'liked': false,
    },
    {
      'name': 'Training Top Nike Sport Clash',
      'price': '\$99',
      'image': 'assets/images/windrunner_jacket_1.png',
      'liked': false,
    },
    {
      'name': 'Trail Running Jacket Nike Windrunner 1',
      'price': '\$99',
      'image': 'assets/images/windrunner_jacket_2.png',
      'liked': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: _selectedIndex == 0
          ? _homeBody()
          : _selectedIndex == 1
          ? WishlistScreen(products: _products)
          : _selectedIndex == 3
          ? _profileScreen()
          : const Center(child: Text("Cart Page")),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _navItem(Icons.home_outlined, 0),
            _navItem(Icons.favorite_border, 1),
            _navItem(Icons.shopping_bag_outlined, 2),
            _navItem(Icons.person_outline, 3),
          ],
        ),
      ),
    );
  }

  // 🏠 Home UI
  Widget _homeBody() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.menu),
                const Icon(Icons.shopping_bag_outlined),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              'Hello, ${widget.username}',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const Text(
              'Welcome to Laza.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            const Text(
              "New Arrival",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) => _productCard(index),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  // ❤️ Wishlist + Cards
  Widget _productCard(int index) {
    final product = _products[index];

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(
                      product['image'],
                      fit: BoxFit.contain,
                      width: double.infinity,
                    ),
                  ),
                ),

                Positioned(
                  right: 8,
                  top: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        product['liked'] = !product['liked'];
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        product['liked']
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: product['liked'] ? Colors.red : Colors.grey,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['name'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  product['price'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 👤 Profile Screen
  Widget _profileScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.person, size: 80),
          const SizedBox(height: 10),

          Text(
            widget.username,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }

  // 🔻 Bottom Nav
  Widget _navItem(IconData icon, int index) {
    final selected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Icon(
        icon,
        color: selected ? const Color(0xFF6C63FF) : Colors.grey,
      ),
    );
  }
}
