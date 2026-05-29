import 'package:flutter/material.dart';
import 'package:flutter_machine_test/controller/api_services.dart';
import 'package:flutter_machine_test/model/product.dart';

import 'package:flutter_machine_test/view/home_screen/card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      appBar: AppBar(
        title: Text('Products List',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
      body: FutureBuilder<List<Product>>(
        future: ApiServices().fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No products found.'));
          } else {
            final products = snapshot.data!;
            return ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: products.length,
              itemBuilder: (context, index) =>
                  CardWidget(product: products[index]),
            );
          }
        },
      ),
    );
  }
}
