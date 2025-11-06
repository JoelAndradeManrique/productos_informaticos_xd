import 'package:donut_app_8sc/screens/login_screen.dart';
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'Mouses';
  List<Product> cartItems = [];
  Set<String> favorites = {};

  final List<String> categories = [
    'Mouses',
    'Teclados',
    'Auriculares',
    'Monitores',
    'Webcams',
  ];

  final Map<String, List<Product>> productsByCategory = {
    'Mouses': [
      Product(
        id: '1',
        name: 'Gaming Pro X',
        brand: 'Logitech',
        price: 89.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse1.png', // <CHANGE> Usar ruta de imagen
      ),
      Product(
        id: '2',
        name: 'Wireless MX',
        brand: 'Logitech',
        price: 129.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse2.png', // <CHANGE> Usar ruta de imagen
      ),
      Product(
        id: '3',
        name: 'Gaming Pro X54',
        brand: 'Logitech',
        price: 89.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse1.png', // <CHANGE> Usar ruta de imagen
      ),
      Product(
        id: '4',
        name: 'k657 MX',
        brand: 'Logitech',
        price: 129.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse2.png', // <CHANGE> Usar ruta de imagen
      ),
      Product(
        id: '1',
        name: 'Gaming Pro X',
        brand: 'Logitech',
        price: 89.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse1.png', // <CHANGE> Usar ruta de imagen
      ),
      Product(
        id: '2',
        name: 'Wireless MX',
        brand: 'Logitech',
        price: 129.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse2.png', // <CHANGE> Usar ruta de imagen
      ),
      Product(
        id: '3',
        name: 'Gaming Pro X54',
        brand: 'Logitech',
        price: 89.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse1.png', // <CHANGE> Usar ruta de imagen
      ),
      Product(
        id: '4',
        name: 'k657 MX',
        brand: 'Logitech',
        price: 129.99,
        category: 'Mouses',
        imagePath: 'lib/images/mouse2.png', // <CHANGE> Usar ruta de imagen
      ),
    ],
    'Teclados': [
      Product(
        id: '3',
        name: 'Mechanical RGB',
        brand: 'Corsair',
        price: 159.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado1.png',
      ),
      Product(
        id: '4',
        name: 'Wireless K380',
        brand: 'Logitech',
        price: 49.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado2.png',
      ),
      Product(
        id: '3',
        name: 'Mechanical RGB',
        brand: 'Corsair',
        price: 159.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado1.png',
      ),
      Product(
        id: '4',
        name: 'Wireless K380',
        brand: 'Logitech',
        price: 49.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado2.png',
      ),
      Product(
        id: '3',
        name: 'Mechanical RGB',
        brand: 'Corsair',
        price: 159.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado1.png',
      ),
      Product(
        id: '4',
        name: 'Wireless K380',
        brand: 'Logitech',
        price: 49.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado2.png',
      ),
      Product(
        id: '3',
        name: 'Mechanical RGB',
        brand: 'Corsair',
        price: 159.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado1.png',
      ),
      Product(
        id: '4',
        name: 'Wireless K380',
        brand: 'Logitech',
        price: 49.99,
        category: 'Teclados',
        imagePath: 'lib/images/teclado2.png',
      ),
    ],
    'Auriculares': [
      Product(
        id: '5',
        name: 'Cloud II',
        brand: 'HyperX',
        price: 99.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono1.png',
      ),
      Product(
        id: '6',
        name: 'Arctis 7',
        brand: 'SteelSeries',
        price: 149.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono2.png',
      ),
      Product(
        id: '5',
        name: 'Cloud II',
        brand: 'HyperX',
        price: 99.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono1.png',
      ),
      Product(
        id: '6',
        name: 'Arctis 7',
        brand: 'SteelSeries',
        price: 149.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono2.png',
      ),

      Product(
        id: '5',
        name: 'Cloud II',
        brand: 'HyperX',
        price: 99.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono1.png',
      ),
      Product(
        id: '6',
        name: 'Arctis 7',
        brand: 'SteelSeries',
        price: 149.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono2.png',
      ),
      Product(
        id: '5',
        name: 'Cloud II',
        brand: 'HyperX',
        price: 99.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono1.png',
      ),
      Product(
        id: '6',
        name: 'Arctis 7',
        brand: 'SteelSeries',
        price: 149.99,
        category: 'Auriculares',
        imagePath: 'lib/images/audifono2.png',
      ),
    ],
    'Monitores': [
      Product(
        id: '7',
        name: '27" 4K UHD',
        brand: 'Dell',
        price: 399.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor1.png',
      ),
      Product(
        id: '8',
        name: '24" Gaming 144Hz',
        brand: 'ASUS',
        price: 279.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor2.png',
      ),
      Product(
        id: '7',
        name: '27" 4K UHD',
        brand: 'Dell',
        price: 399.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor1.png',
      ),
      Product(
        id: '8',
        name: '24" Gaming 144Hz',
        brand: 'ASUS',
        price: 279.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor2.png',
      ),
      Product(
        id: '7',
        name: '27" 4K UHD',
        brand: 'Dell',
        price: 399.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor1.png',
      ),
      Product(
        id: '8',
        name: '24" Gaming 144Hz',
        brand: 'ASUS',
        price: 279.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor2.png',
      ),
      Product(
        id: '7',
        name: '27" 4K UHD',
        brand: 'Dell',
        price: 399.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor1.png',
      ),
      Product(
        id: '8',
        name: '24" Gaming 144Hz',
        brand: 'ASUS',
        price: 279.99,
        category: 'Monitores',
        imagePath: 'lib/images/monitor2.png',
      ),
    ],
    'Webcams': [
      Product(
        id: '9',
        name: 'C920 HD Pro',
        brand: 'Logitech',
        price: 79.99,
        category: 'Webcams',
        imagePath: 'lib/images/web1.png',
      ),
      Product(
        id: '10',
        name: 'StreamCam',
        brand: 'Logitech',
        price: 169.99,
        category: 'Webcams',
        imagePath: 'lib/images/web2.png',
      ),
      Product(
        id: '9',
        name: 'C920 HD Pro',
        brand: 'Logitech',
        price: 79.99,
        category: 'Webcams',
        imagePath: 'lib/images/web1.png',
      ),
      Product(
        id: '10',
        name: 'StreamCam',
        brand: 'Logitech',
        price: 169.99,
        category: 'Webcams',
        imagePath: 'lib/images/web2.png',
      ),
      Product(
        id: '9',
        name: 'C920 HD Pro',
        brand: 'Logitech',
        price: 79.99,
        category: 'Webcams',
        imagePath: 'lib/images/web1.png',
      ),
      Product(
        id: '10',
        name: 'StreamCam',
        brand: 'Logitech',
        price: 169.99,
        category: 'Webcams',
        imagePath: 'lib/images/web2.png',
      ),
      Product(
        id: '9',
        name: 'C920 HD Pro',
        brand: 'Logitech',
        price: 79.99,
        category: 'Webcams',
        imagePath: 'lib/images/web1.png',
      ),
      Product(
        id: '10',
        name: 'StreamCam',
        brand: 'Logitech',
        price: 169.99,
        category: 'Webcams',
        imagePath: 'lib/images/web2.png',
      ),
    ],
  };

  void toggleFavorite(String productId) {
    setState(() {
      if (favorites.contains(productId)) {
        favorites.remove(productId);
      } else {
        favorites.add(productId);
      }
    });
  }

  void addToCart(Product product) {
    setState(() {
      cartItems.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} agregado al carrito'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFF00D9FF),
      ),
    );
  }

  double get totalPrice {
    return cartItems.fold(0, (sum, item) => sum + item.price);
  }

  @override
  Widget build(BuildContext context) {
    final currentProducts = productsByCategory[selectedCategory] ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E27),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          // <CHANGE> Cambiar ícono de usuario por logout y agregar funcionalidad
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              // Mostrar diálogo de confirmación
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    backgroundColor: const Color(0xFF1A1F2E),
                    title: const Text(
                      '¿Cerrar sesión?',
                      style: TextStyle(color: Colors.white),
                    ),
                    content: const Text(
                      '¿Estás seguro que deseas cerrar sesión?',
                      style: TextStyle(color: Colors.white70),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Cerrar diálogo
                        },
                        child: const Text(
                          'Cancelar',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Cerrar diálogo
                          // Navegar al login y limpiar el stack de navegación
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                            (route) =>
                                false, // Eliminar todas las rutas anteriores
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00D9FF),
                          foregroundColor: const Color(0xFF0A0E27),
                        ),
                        child: const Text('Cerrar sesión'),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF0A0E27),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(
                        text: 'Tarea Móviles ',
                        style: TextStyle(color: Colors.white),
                      ),
                      TextSpan(
                        text: 'Tech',
                        style: TextStyle(color: Color(0xFF00D9FF)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Categories
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return CategoryChip(
                        label: category,
                        icon: _getCategoryIcon(category),
                        isSelected: selectedCategory == category,
                        onTap: () {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Products Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: currentProducts.length,
              itemBuilder: (context, index) {
                final product = currentProducts[index];
                return ProductCard(
                  product: product,
                  isFavorite: favorites.contains(product.id),
                  onFavoriteToggle: () => toggleFavorite(product.id),
                  onAddToCart: () => addToCart(product),
                );
              },
            ),
          ),
        ],
      ),

      // Bottom Cart Bar
      bottomNavigationBar: cartItems.isNotEmpty
          ? Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1F2E),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${cartItems.length} ${cartItems.length == 1 ? 'Item' : 'Items'} | \$${totalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'Envío incluido',
                          style: TextStyle(color: Colors.white60, fontSize: 12),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00D9FF),
                        foregroundColor: const Color(0xFF0A0E27),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Ver Carrito',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Mouses':
        return Icons.mouse;
      case 'Teclados':
        return Icons.keyboard;
      case 'Auriculares':
        return Icons.headphones;
      case 'Monitores':
        return Icons.monitor;
      case 'Webcams':
        return Icons.videocam;
      default:
        return Icons.devices;
    }
  }
}
