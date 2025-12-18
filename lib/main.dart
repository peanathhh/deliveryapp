import 'package:flutter/material.dart';

void main() {
  runApp(const MealMateApp());
}

// ================= APP ROOT =================
class MealMateApp extends StatelessWidget {
  const MealMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MealMate',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const MainPage(),
    );
  }
}

// ================= FOOD MODEL =================
class Food {
  final String name;
  final int price;
  final double rating;
  final IconData icon;

  Food(this.name, this.price, this.rating, this.icon);
}

// ================= MAIN PAGE =================
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final List<Food> menu = [
    Food('Cheese Burger', 149, 4.5, Icons.fastfood),
    Food('Pepperoni Pizza', 299, 4.7, Icons.local_pizza),
    Food('Creamy Pasta', 199, 4.4, Icons.ramen_dining),
  ];

  final List<Food> cart = [];

  void addToCart(Food food) {
    setState(() {
      cart.add(food);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${food.name} added to cart')),
    );
  }

  void removeFromCart(int index) {
    setState(() {
      cart.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(cartCount: cart.length),
      MenuPage(menu: menu, onAdd: addToCart),
      CartPage(
        cart: cart,
        onRemove: removeFromCart,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('MealMate'),
        leading: Padding(
          padding: const EdgeInsets.all(6),
          child: CircleAvatar(
            backgroundImage: const AssetImage('assets/images/logo.png'),
            backgroundColor: Colors.white,
          ),
        ),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.restaurant_menu), label: 'Menu'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Cart'),
        ],
      ),
    );
  }
}

// ================= HOME PAGE =================
class HomePage extends StatelessWidget {
  final int cartCount;

  const HomePage({super.key, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // LOGO
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.orange.shade100,
            backgroundImage: const AssetImage('assets/images/logo.png'),
          ),

          const SizedBox(height: 20),

          // APP NAME
          const Text(
            'MealMate',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),

          const SizedBox(height: 8),

          // TAGLINE
          const Text(
            'Fast • Fresh • Delivered to You',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),

          const SizedBox(height: 30),

          // ABOUT COMPANY
          _infoCard(
            title: 'About MealMate',
            child: const Text(
              'MealMate is a modern food delivery app designed to give users '
              'a fast, easy, and enjoyable ordering experience. '
              'We connect hungry customers with delicious meals anytime, anywhere.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
          ),

          const SizedBox(height: 20),

          // APP FLOW
          _infoCard(
            title: 'How the App Works',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _flowRow(Icons.home, 'Browse the home page'),
                _flowRow(Icons.restaurant_menu, 'Choose meals from the menu'),
                _flowRow(Icons.shopping_cart, 'Add food to your cart'),
                _flowRow(Icons.payment, 'Checkout and enjoy your meal'),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // CONTACT DETAILS
          _infoCard(
            title: 'Contact Us',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _contactRow(Icons.phone, 'Phone', '+63 912 345 6789'),
                _contactRow(Icons.email, 'Email', 'support@mealmate.com'),
                _contactRow(Icons.location_on, 'Location',
                    'Pangasinan City, Philippines'),
                _contactRow(Icons.access_time, 'Business Hours',
                    'Mon – Sun | 9:00 AM – 10:00 PM'),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // EXTRA INFO
          _infoCard(
            title: 'Why Choose MealMate?',
            child: const Text(
              '✔ Easy to use\n'
              '✔ Fast delivery\n'
              '✔ Affordable meals\n'
              '✔ User-friendly design',
              style: TextStyle(fontSize: 15, height: 1.6),
            ),
          ),

          const SizedBox(height: 25),

          // CART STATUS
          Text(
            'Items currently in cart: $cartCount',
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}

// ================= SMALL UI HELPERS =================
Widget _infoCard({required String title, required Widget child}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    ),
  );
}

class _flowRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _flowRow(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _contactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _contactRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.orange),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 15),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ================= MENU PAGE =================
class MenuPage extends StatelessWidget {
  final List<Food> menu;
  final Function(Food) onAdd;

  const MenuPage({
    super.key,
    required this.menu,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: menu.length,
      itemBuilder: (context, index) {
        final food = menu[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange.shade100,
              child: Icon(food.icon, color: Colors.orange),
            ),
            title: Text(food.name),
            subtitle: Text('₱${food.price} • ⭐ ${food.rating}'),
            trailing: ElevatedButton(
              onPressed: () => onAdd(food),
              child: const Text('Add'),
            ),
          ),
        );
      },
    );
  }
}

// ================= CART PAGE =================
class CartPage extends StatelessWidget {
  final List<Food> cart;
  final Function(int) onRemove;

  const CartPage({
    super.key,
    required this.cart,
    required this.onRemove,
  });

  int get totalPrice {
    return cart.fold(0, (sum, item) => sum + item.price);
  }

  @override
  Widget build(BuildContext context) {
    if (cart.isEmpty) {
      return const Center(
        child: Text(
          'Your cart is empty 🛒',
          style: TextStyle(fontSize: 20),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: cart.length,
            itemBuilder: (context, index) {
              final food = cart[index];
              return ListTile(
                leading: Icon(food.icon, color: Colors.orange),
                title: Text(food.name),
                subtitle: Text('₱${food.price}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => onRemove(index),
                ),
              );
            },
          ),
        ),

        // TOTAL + CHECKOUT
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.orange.shade100,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '₱$totalPrice',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Checkout successful 🎉'),
                    ),
                  );
                },
                child: const Text('Checkout'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
