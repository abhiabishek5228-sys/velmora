import 'package:flutter/material.dart';
import 'package:velmora_apk/widgets/coustomtile.dart';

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
                color: Colors.purple[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.image, size: 100, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            Card(color: Colors.purple[300],
              child: Coustomtile(
                leading: Icons.shopping_bag,
                tittle: "Product Name",
                sub: product["name"] ?? "",
              ),
            ),

            Card(color: Colors.purple[300],
              child: Coustomtile(
                leading: Icons.category,
                tittle: "Category",
                sub: product["category"] ?? "",
              ),
            ),

            Card(color: Colors.purple[300],
              child: Coustomtile(
                leading: Icons.inventory,
                tittle: "Stock",
                sub: product["stock"] ?? "",
              ),
            ),

            Card(color: Colors.purple[300],
              child: Coustomtile(
                leading: Icons.currency_rupee,
                tittle: "Price",
                sub: "₹${product["price"]}",
              ),
            ),

            Card(color: Colors.purple[300],
              child: Coustomtile(
                leading: Icons.description,
                tittle: "Description",
                sub: product["description"] ?? "",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
