import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Para cargar archivos desde los assets

class ProductDetailScreen extends StatefulWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Map<String, dynamic>? _product;

  @override
  void initState() {
    super.initState();
    _loadProductDetails();
  }

  // Cargar detalles del producto desde el archivo JSON local
  Future<void> _loadProductDetails() async {
    try {
      final String response = await rootBundle.loadString('assets/data/books.json');
      final List<dynamic> data = json.decode(response);

      setState(() {
        // Convertir productId a String para coincidir con _id en el JSON
        _product = data.firstWhere(
          (product) => product["_id"].toString() == widget.productId,
          orElse: () => null,
        );
      });
    } catch (e) {
      print("Error al cargar los detalles del producto: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de producto'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: _product == null
          ? const Center(child: CircularProgressIndicator())
          : _buildProductDetails(),
    );
  }

  // Widget para construir los detalles del producto
  Widget _buildProductDetails() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Centrar contenido horizontalmente
          children: [
            // Mostrar imagen del libro si existe
            if (_product?['thumbnailUrl'] != null)
              Image.network(
                _product!['thumbnailUrl'],
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            const SizedBox(height: 10),
            // Mostrar nombre del libro, centrado
            Center(
              child: Text(
                'Nombre: ${_product?['title'] ?? 'Nombre no disponible'}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            // Mostrar autores, centrado
            Center(
              child: Text(
                'Autores: ${_product?['authors']?.join(", ") ?? 'Autores no disponibles'}',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            // Mostrar ISBN, centrado
            Center(
              child: Text(
                'ISBN: ${_product?['isbn'] ?? 'ISBN no disponible'}',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            // Título de la sección de descripción
            const Text(
              'Descripción:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _getDescription(),
          ],
        ),
      ),
    );
  }

  // Función para obtener la descripción
  Widget _getDescription() {
    final product = _product;
    String description = 'Descripción no disponible';

    if (product != null) {
      // Verificar si hay longDescription o shortDescription
      if (product['longDescription'] != null && product['longDescription'].isNotEmpty) {
        description = product['longDescription'];
      } else if (product['shortDescription'] != null && product['shortDescription'].isNotEmpty) {
        description = product['shortDescription'];
      }
    }

    // Mostrar la descripción con Text y justificación
    return Text(
      description,
      textAlign: TextAlign.justify, // Justificar el texto
      style: const TextStyle(fontSize: 14),
    );
  }
}
