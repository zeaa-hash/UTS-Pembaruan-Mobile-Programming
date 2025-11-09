import 'package:flutter/material.dart';
import '../widgets/food_card.dart';
import 'cart_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> cartItems = [];

  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.local_pizza, 'label': 'Pizza'},
    {'icon': Icons.fastfood, 'label': 'Burger'},
    {'icon': Icons.local_cafe, 'label': 'Minuman'},
    {'icon': Icons.ramen_dining, 'label': 'Ramen'},
    {'icon': Icons.icecream, 'label': 'Dessert'},
  ];

  final List<Map<String, dynamic>> foods = [
    {'name': 'Pizza Mozarella', 'price': 45000, 'image': 'assets/pizza.jpg'},
    {'name': 'Burger Special', 'price': 28000, 'image': 'assets/burger.jpg'},
    {'name': 'Minuman Segar', 'price': 10000, 'image': 'assets/drink.jpg'},
    {'name': 'Sushi Deluxe', 'price': 38000, 'image': 'assets/sushi.jpg'},
    {'name': 'Cake Coklat', 'price': 15000, 'image': 'assets/dessert.jpg'},
  ];

  // Menambahkan item ke keranjang
  void addToCart(Map<String, dynamic> food) {
    setState(() => cartItems.add(food));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${food['name']} ditambahkan ke keranjang 🛒'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // Navigasi antar tab
  void onTabTapped(int index) {
    setState(() => selectedIndex = index);
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CartPage(cartItems: cartItems)),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfilePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = screenWidth > 1200
        ? 4
        : screenWidth > 800
        ? 3
        : 2;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Foodie Market'),
        backgroundColor: Colors.orange,
        elevation: 0,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => onTabTapped(1),
              ),
              if (cartItems.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      cartItems.length.toString(),
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Helloww..👋'
                'Yuk, pilih makanan favoritmu dan nikmati promo menarik hari ini! 😋',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              // Banner Promosi
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/banner.jpeg',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 25),

              const Text(
                'Kategori',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              // Kategori Makanan
              Wrap(
                spacing: 20,
                runSpacing: 15,
                alignment: WrapAlignment.start,
                children: categories.map((category) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.orange.shade100,
                        radius: 30,
                        child: Icon(
                          category['icon'],
                          color: Colors.orange.shade800,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        category['label'],
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),
              const Text(
                'Rekomendasi Hari Ini 🍱',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              // Grid Produk Responsif
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.9,
                ),
                itemCount: foods.length,
                itemBuilder: (context, index) {
                  final food = foods[index];
                  return FoodCard(
                    name: food['name'],
                    price: food['price'],
                    image: food['image'],
                    onAdd: () => addToCart(food),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: onTabTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
