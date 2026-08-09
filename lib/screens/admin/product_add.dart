import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';

class ProductAdd extends StatefulWidget {
  const ProductAdd({super.key});

  @override
  State<ProductAdd> createState() => _ProductAddState();
}

class _ProductAddState extends State<ProductAdd> {
  String? selectedCategory;
  final form = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final stockController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    stockController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Product"),
        centerTitle: true,
        backgroundColor: Colors.pink[200],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: form,
          child: Column(
            children: [
              // Image placeholder
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.grey[300],
                child: IconButton(
                  onPressed: () {
                    // Image picker logic (you can add later)
                  },
                  icon: const Icon(Icons.photo_camera_outlined),
                ),
              ),
              const SizedBox(height: 10),
              const Text("Add picture"),
              const SizedBox(height: 20),

              // Product name
              TextFormField(
                controller: nameController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter the product name";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Product Name",
                  prefixIcon: const Icon(Icons.branding_watermark),
                ),
              ),
              const SizedBox(height: 15),

              // 🔄 Category dropdown with live categories + "Add New"
              StreamBuilder<QuerySnapshot>(
                stream: context.read<AdminProvider>().getCategories(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Text("Error: ${snapshot.error}");
                  }

                  // If no categories exist, show a message and a button to add one
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Column(
                      children: [
                        const Text("No categories yet. Add one now."),
                        TextButton(
                          onPressed: () => _showAddCategoryDialog(context),
                          child: const Text("Add Category"),
                        ),
                      ],
                    );
                  }

                  // Build list of category names
                  final categories = snapshot.data!.docs
                      .map((doc) => doc["name"] as String)
                      .toList();

                  // Dropdown items: existing categories + "Add New"
                  final dropdownItems = [
                    ...categories.map((cat) => DropdownMenuItem(
                          value: cat,
                          child: Text(cat),
                        )),
                    const DropdownMenuItem(
                      value: "__add_new__",
                      child: Row(
                        children: [
                          Icon(Icons.add, size: 20),
                          SizedBox(width: 8),
                          Text("Add New Category"),
                        ],
                      ),
                    ),
                  ];

                  return DropdownButtonFormField<String>(
                    value: selectedCategory,
                    decoration: InputDecoration(
                      hintText: "Select Category",
                      prefixIcon: const Icon(Icons.category),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    items: dropdownItems,
                    onChanged: (value) {
                      if (value == "__add_new__") {
                        _showAddCategoryDialog(context);
                      } else {
                        setState(() {
                          selectedCategory = value;
                        });
                      }
                    },
                    validator: (value) {
                      if (value == null || value == "__add_new__") {
                        return "Please select a category";
                      }
                      return null;
                    },
                  );
                },
              ),
              const SizedBox(height: 15),

              // Stock
              TextFormField(
                keyboardType: TextInputType.number,
                controller: stockController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter the stock availability";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Stock Availability",
                  prefixIcon: const Icon(Icons.inventory),
                ),
              ),
              const SizedBox(height: 15),

              // Description
              TextFormField(
                controller: descriptionController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter the product description";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Product Description",
                  prefixIcon: const Icon(Icons.description),
                ),
              ),
              const SizedBox(height: 15),

              // Price
              TextFormField(
                keyboardType: TextInputType.number,
                controller: priceController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter the product price";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Product Price",
                  prefixIcon: const Icon(Icons.currency_rupee),
                ),
              ),
              const SizedBox(height: 25),

              // Add Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[200],
                  ),
                  onPressed: () {
                    if (form.currentState!.validate()) {
                      context.read<AdminProvider>().addProduct(
                        name: nameController.text.trim(),
                        category: selectedCategory ?? "",
                        stock: stockController.text.trim(),
                        description: descriptionController.text.trim(),
                        price: priceController.text.trim(),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Product added successfully"),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    "Add Product",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Dialog to add a new category
  void _showAddCategoryDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add New Category"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Category name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                await context.read<AdminProvider>().addCategory(name);
                if (!context.mounted) return;
                setState(() {
                  selectedCategory = name;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Category '$name' added")),
                );
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}