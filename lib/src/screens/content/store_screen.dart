import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:villabook/src/screens/content/products_screen.dart';
import 'package:villabook/src/screens/home_screen.dart';
import 'package:villabook/src/theme/app_theme.dart';

import 'bottom_navigation_bar.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  _StoreScreenState createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  List<dynamic> _books = [];
  List<String> _categories = [];
  Map<String, List<dynamic>> _categoryBooks = {};

  @override
  void initState() {
    super.initState();
    _loadBooksFromAssets();
  }

  Future<void> _loadBooksFromAssets() async {
    final String response = await rootBundle.loadString('assets/data/books.json');
    final List<dynamic> data = json.decode(response);

    setState(() {
      _books = data;
      _categories = _getUniqueCategories();
      _categoryBooks = _groupBooksByCategory();
    });
  }

  List<String> _getUniqueCategories() {
    Set<String> categories = {};
    for (var book in _books) {
      if (book['categories'] != null) {
        categories.addAll(List<String>.from(book['categories']).where((category) => category.isNotEmpty));
      }
    }
    return categories.toList();
  }

  int _selectedIndex = 0;
  
  Map<String, List<dynamic>> _groupBooksByCategory() {
    Map<String, List<dynamic>> categoryBooks = {};
    for (var book in _books) {
      if (book['categories'] != null) {
        for (var category in book['categories']) {
          if (category.isNotEmpty) {
            categoryBooks.putIfAbsent(category, () => []);
            categoryBooks[category]?.add(book);
          }
        }
      }
    }
    return categoryBooks;
  }

  String _getCategoryBackground(String category) {
    switch (category) {
      case 'Open Source':
        return 'assets/images/librosopensurce.jpg';
      case 'Mobile':
        return 'assets/images/mobile.jpg';
      case 'Java':
        return 'assets/images/java.jpg';
      case 'Software Engineering':
        return 'assets/images/se.png';
      case 'Internet':
        return 'assets/images/inernet.png';
      case 'Web Development':
        return 'assets/images/web developer.png';
      case 'Miscellaneous':
        return 'assets/images/miscellaneous.png';
      case 'Microsoft .NET':
        return 'assets/images/Microsoft net.png';
      case 'Microsoft':
        return 'assets/images/Microsoft.png';
      case 'Next Generation Databases':
        return 'assets/images/bd.png'; 
      case 'PowerBuilder':
        return 'assets/images/PowerBuilder.png';
      // case 'Client-Server':
      //   return 'assets/images/';
      // case 'Computer Graphics':
      //   return 'assets/images/'; 
      // case 'Object-Oriented Programming':
      //   return 'assets/images/';
      // case 'S':
      //   return 'assets/images/';
      // case 'Networking':
      //   return 'assets/images/'; 
      // case 'Theory':
      //   return 'assets/images/';
      // case 'Programming':
      //   return 'assets/images/';
      // case 'Python':
      //   return 'assets/images/'; 
      // case 'Mobile Technology':
      //   return 'assets/images/';
      // case 'Business':
      //   return 'assets/images/';
      // case 'XML':
      //   return 'assets/images/';                                                     
      default:
        return 'assets/images/PowerBuilder.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Categorías de Libros'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: _categories.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final backgroundImage = _getCategoryBackground(category);

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.0),
                      image: DecorationImage(
                        image: AssetImage(backgroundImage),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          const Color.fromARGB(255, 0, 0, 0).withOpacity(0.6),
                          BlendMode.darken,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Nombre de la categoría
                        Text(
                          '${index + 1}. $category',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        //const SizedBox(height: 10),
                        // Mostrar los tres primeros libros de la categoría
                        // if (booksInCategory.isNotEmpty)
                        //   Column(
                        //     children: List.generate(
                        //       booksInCategory.length > 3 ? 3 : booksInCategory.length,
                        //       (bookIndex) {
                        //         final book = booksInCategory[bookIndex];
                        //         return Padding(
                        //           padding: const EdgeInsets.only(bottom: 6.0),
                        //           child: Text(
                        //             book['title'],
                        //             style: const TextStyle(
                        //               fontSize: 14,
                        //               fontWeight: FontWeight.w400,
                        //               color: Colors.white70,
                        //             ),
                        //           ),
                        //         );
                        //       },
                        //     ),
                        //   ),
                        const SizedBox(height: 15),
                        // Botón para ver productos
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductsScreen(
                                  categoryId: category,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12.0, horizontal: 20.0),
                            decoration: BoxDecoration(
                              color: Colors.blueAccent,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: const Text(
                              'Ver productos de esta categoría',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              bottomNavigationBar: const CustomBottomNavigationBar(),
      ),
    );
  }
}
