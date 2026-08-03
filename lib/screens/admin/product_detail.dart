import 'package:flutter/material.dart';

class ProductDetail extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetail({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        backgroundColor: Colors.pink[200],
        title: const Text(
          "Product Details",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.image, size: 100, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.shopping_bag),
                title: const Text("Product Name"),
                subtitle: Text(product["name"] ?? ""),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.category),
                title: const Text("Category"),
                subtitle: Text(product["category"] ?? ""),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.inventory),
                title: const Text("Stock"),
                subtitle: Text(product["stock"] ?? ""),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.currency_rupee),
                title: const Text("Price"),
                subtitle: Text("₹${product["price"]}"),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.description),
                title: const Text("Description"),
                subtitle: Text(product["description"] ?? ""),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
