import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';
import 'package:velmora_apk/screens/admin/product_detail.dart';
import 'package:velmora_apk/screens/admin/product_edit.dart';

class CategoryDetails extends StatelessWidget {
  final String categoryName;

  const CategoryDetails({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AdminProvider>();

    return Scaffold(
      backgroundColor: Colors.purple[300],
      appBar: AppBar(
        backgroundColor: Colors.pink[300],
        title: Text(categoryName),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: provider.getProductsByCategory(categoryName),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                "No Products in $categoryName",
                style: const TextStyle(fontSize: 18),
              ),
            );
          }

          final products = snapshot.data!.docs;

          return Column(
            children: [
              Card(
                margin: const EdgeInsets.all(12),
                color: Colors.pink[100],
                child: ListTile(
                  leading: const Icon(Icons.category),
                  title: Text(categoryName),
                  subtitle: Text("${products.length} Products"),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final document = products[index];
                    final data = document.data() as Map<String, dynamic>;

                    final docId = document.id;

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      color: Colors.pink[100],
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetail(product: data),
                            ),
                          );
                        },

                        onLongPress: () {
                          showDialog(
                            context: context,
                            builder: (_) {
                              return AlertDialog(
                                title: Text(data["name"]),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Stock : ${data["stock"]}"),
                                    Text("Price : ₹${data["price"]}"),
                                    Text(data["description"]),
                                  ],
                                ),
                                actions: [
                                  // Edit Product
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => ProductEdit(
                                            docId: docId,
                                            product: data,
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text("Edit"),
                                  ),

                                  // Change Category
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);

                                      showModalBottomSheet(
                                        context: context,
                                        builder: (_) {
                                          return StreamBuilder<QuerySnapshot>(
                                            stream: provider.getCategories(),
                                            builder: (context, snapshot) {
                                              if (!snapshot.hasData) {
                                                return const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                );
                                              }

                                              final categories =
                                                  snapshot.data!.docs;

                                              return ListView.builder(
                                                itemCount: categories.length,
                                                itemBuilder: (context, index) {
                                                  final category =
                                                      categories[index].data()
                                                          as Map<
                                                            String,
                                                            dynamic
                                                          >;

                                                  return ListTile(
                                                    leading: const Icon(
                                                      Icons.category,
                                                    ),
                                                    title: Text(
                                                      category["name"],
                                                    ),
                                                    onTap: () async {
                                                      await provider
                                                          .changeProductCategory(
                                                            docId: docId,
                                                            category:
                                                                category["name"],
                                                          );

                                                      if (!context.mounted)
                                                        return;

                                                      Navigator.pop(context);

                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            "Category Changed",
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                              );
                                            },
                                          );
                                        },
                                      );
                                    },
                                    child: const Text("Change Category"),
                                  ),

                                  // Remove From Category
                                  TextButton(
                                    onPressed: () async {
                                      await provider.removeFromCategory(docId);

                                      if (!context.mounted) return;

                                      Navigator.pop(context);

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Product Removed From Category",
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      "Remove Category",
                                      style: TextStyle(color: Colors.orange),
                                    ),
                                  ),

                                  // Delete Product
                                  TextButton(
                                    onPressed: () async {
                                      await provider.deleteproduct(docId);

                                      if (!context.mounted) return;

                                      Navigator.pop(context);

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text("Product Deleted"),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      "Delete",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },

                        leading: const Icon(Icons.shopping_bag),

                        title: Text(data["name"]),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Stock : ${data["stock"]}"),

                            Text(
                              data["description"],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),

                        trailing: Text(
                          "₹${data["price"]}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
