import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';

class ProductEdit extends StatefulWidget {
  final String docId;
  final Map<String, dynamic> product;

  const ProductEdit({
    super.key,
    required this.docId,
    required this.product,
  });

  @override
  State<ProductEdit> createState() => _ProductEditState();
}

class _ProductEditState extends State<ProductEdit> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController stockController;
  late TextEditingController descriptionController;
  late TextEditingController priceController;

  String? selectedCategory;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.product["name"] ?? "");
    stockController = TextEditingController(text: widget.product["stock"] ?? "");
    descriptionController = TextEditingController(text: widget.product["description"] ?? "");
    priceController = TextEditingController(text: widget.product["price"] ?? "");
    // Get the product's current category (if it exists)
    selectedCategory = widget.product["category"] != null && widget.product["category"].toString().isNotEmpty
        ? widget.product["category"].toString()
        : null;
  }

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
        title: const Text("Edit Product"),
        centerTitle: true,
        backgroundColor: Colors.pink[200],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const CircleAvatar(
                radius: 45,
                child: Icon(Icons.photo_camera_outlined, size: 35),
              ),
              const SizedBox(height: 10),
              const Text("Edit Product"),
              const SizedBox(height: 20),

              // Product Name
              TextFormField(
                controller: nameController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Product Name";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Product Name",
                  prefixIcon: const Icon(Icons.shopping_bag),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
              const SizedBox(height: 15),

              // Category Dropdown
              StreamBuilder<QuerySnapshot>(
                stream: context.read<AdminProvider>().getCategories(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Text("Error loading categories: ${snapshot.error}");
                  }

                  // If no categories exist yet
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Column(
                      children: [
                        const Text("No categories found. Please add one."),
                        TextButton(
                          onPressed: () => _showAddCategoryDialog(context),
                          child: const Text("Add Category"),
                        ),
                      ],
                    );
                  }

                  final categories = snapshot.data!.docs
                      .map((doc) => doc["name"] as String)
                      .toList();

                  // Ensure the current category is in the list (if it exists)
                  if (selectedCategory != null && !categories.contains(selectedCategory)) {
                    // If not, fall back to the first category or null
                    selectedCategory = categories.isNotEmpty ? categories.first : null;
                  }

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
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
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
                controller: stockController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Stock";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Stock",
                  prefixIcon: const Icon(Icons.inventory),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
              const SizedBox(height: 15),

              // Description
              TextFormField(
                controller: descriptionController,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Description";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Description",
                  prefixIcon: const Icon(Icons.description),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
              const SizedBox(height: 15),

              // Price
              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Price";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Price",
                  prefixIcon: const Icon(Icons.currency_rupee),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
              const SizedBox(height: 25),

              // Update Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[200],
                  ),
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      await context.read<AdminProvider>().editproduct(
                        docId: widget.docId,
                        name: nameController.text.trim(),
                        category: selectedCategory ?? "",
                        stock: stockController.text.trim(),
                        description: descriptionController.text.trim(),
                        price: priceController.text.trim(),
                      );

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Product Updated Successfully"),
                          backgroundColor: Colors.green,
                        ),
                      );

                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Update Product", style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Dialog to add a new category – with proper mounted check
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