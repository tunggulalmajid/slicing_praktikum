import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:slicing_praktikum/models/product.dart';
import 'package:http/http.dart' as http;

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  Future<List<Product>> fetchProduct() async {
    final url = Uri.parse('https://api.dianeka.web.id/api/products');

    try {
      final respons = await http.get(url);
      if (respons.statusCode == 200) {
        Map<String, dynamic> body = json.decode(respons.body);
        List<dynamic> data = body['data'] ?? [];
        return data.map((product) => Product.fromJson(product)).toList();
      } else {
        throw Exception("Gagal Mengambil data produk ${respons.statusCode}");
      }
    } catch (e) {
      throw Exception("terjadi Kesalahan : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Halaman Produk")),
      body: FutureBuilder<List<Product>>(
        future: fetchProduct(),
        builder: (context, snapshot) {
          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final item = products[index];
              return ListTile(
                leading: Image(
                  image: NetworkImage(item.imageUrl),
                  fit: BoxFit.cover,
                  width: 80,
                ),
                title: Text(item.name),
                subtitle: Text("${item.price}"),
                
                              );
            },
          );
        },
      ),
    );
  }
}
