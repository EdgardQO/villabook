import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:villabook/models/cart_provider.dart';
import 'package:villabook/src/screens/content/product_detail_screen.dart';
import 'package:villabook/src/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'bottom_navigation_bar.dart';

class ProductsScreen extends StatefulWidget {
  final String categoryId;
  const ProductsScreen({super.key, required this.categoryId});

  @override
  _ProductsScreenState createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List<dynamic> _books = [];

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  int _selectedIndex = 0;

  Future<void> _loadBooks() async {
    final String response = await rootBundle.loadString('assets/data/books.json');
    final List<dynamic> data = json.decode(response);

    setState(() {
      _books = data.where((book) {
        List<dynamic> categories = book['categories'] ?? [];
        return categories.contains(widget.categoryId) && book['_id'] != null;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Libros'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: _books.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 3 / 5,
                ),
                itemCount: _books.length,
                itemBuilder: (context, index) {
                  final book = _books[index];

                  final String thumbnailUrl = book["thumbnailUrl"] ?? 'https://via.placeholder.com/150';
                  final String title = book["title"] ?? 'Sin título';
                  final String authors = book["authors"] != null ? book["authors"].join(', ') : 'Desconocido';
                  final String isbn = book["isbn"] ?? 'ISBN desconocido';
                  final double price = book["precio"]?.toDouble() ?? 0.0;
                  final double offerPrice = book["precio_oferta"]?.toDouble() ?? price;

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(
                            productId: book["_id"].toString(),
                          ),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 3,
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10),
                                  ),
                                  child: Image.network(
                                    thumbnailUrl,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        title,
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        authors,
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                          color: Colors.black54,
                                          fontSize: 14,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        isbn,
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                          color: Colors.black38,
                                          fontSize: 12,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Text(
                                            '\S./${offerPrice.toStringAsFixed(2)}',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: offerPrice < price
                                                  ? const Color.fromARGB(255, 0, 0, 0)
                                                  : const Color.fromARGB(255, 0, 0, 0),
                                            ),
                                          ),
                                          if (offerPrice < price)
                                            Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: Text(
                                                '\S./${price.toStringAsFixed(2)}',
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Color.fromARGB(255, 255, 0, 0),
                                                  decoration: TextDecoration.lineThrough,
                                                  decorationColor: Color.fromARGB(255, 255, 0, 0),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            right: 8,
                            top: 8,
                            child: IconButton(
                              icon: const Icon(Icons.add_shopping_cart, color: Colors.green),
                              onPressed: () {
                                final cartItem = {
                                  'image': thumbnailUrl,
                                  'title': title,
                                  'price': offerPrice,
                                };

                                Provider.of<CartProvider>(context, listen: false).addItem(cartItem);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Producto añadido al carrito')),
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
        bottomNavigationBar: const CustomBottomNavigationBar(),
      ),
    );
  }
}
