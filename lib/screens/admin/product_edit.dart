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
  late TextEditingController categoryController;
  late TextEditingController stockController;
  late TextEditingController descriptionController;
  late TextEditingController priceController;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(text: widget.product["name"] ?? "");

    categoryController =
        TextEditingController(text: widget.product["category"] ?? "");

    stockController =
        TextEditingController(text: widget.product["stock"] ?? "");

    descriptionController =
        TextEditingController(text: widget.product["description"] ?? "");

    priceController =
        TextEditingController(text: widget.product["price"] ?? "");
  }

  @override
  void dispose() {
    nameController.dispose();
    categoryController.dispose();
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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const CircleAvatar(
                radius: 45,
                child: Icon(
                  Icons.photo_camera_outlined,
                  size: 35,
                ),
              ),

              const SizedBox(height: 10),

              const Text("Edit Product"),

              const SizedBox(height: 20),

              TextFormField(
                controller: nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Product Name";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Product Name",
                  prefixIcon: const Icon(Icons.shopping_bag),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: categoryController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Category";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Category",
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: stockController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Stock";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Stock",
                  prefixIcon: const Icon(Icons.inventory),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: descriptionController,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Description";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Description",
                  prefixIcon: const Icon(Icons.description),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Price";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Price",
                  prefixIcon: const Icon(Icons.currency_rupee),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      context.read<AdminProvider>().editproduct(
                            docId: widget.docId,
                            name: nameController.text.trim(),
                            category: categoryController.text.trim(),
                            stock: stockController.text.trim(),
                            description: descriptionController.text.trim(),
                            price: priceController.text.trim(), 
                          );

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Product Updated Successfully",
                          ),
                        ),
                      );

                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    "Update Product",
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
}