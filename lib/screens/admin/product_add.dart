import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';

class ProductAdd extends StatefulWidget {
  const ProductAdd({super.key});

  

  @override
  State<ProductAdd> createState() => _ProductAddState();
}

class _ProductAddState extends State<ProductAdd> {
  final form = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final stockController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Product"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: form,
          child: Column(
            children: [
              CircleAvatar(
                radius: 45,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.photo_camera_outlined),
                ),
              ),
              SizedBox(height: 15),
              Text("Add picture"),
              SizedBox(height: 15),
              TextFormField(
                controller: nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter the product name";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Product Name",
                  prefixIcon: Icon(Icons.branding_watermark),
                ),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: categoryController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter the product Category";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Product Category",
                  prefixIcon: Icon(Icons.category),
                ),
              ),
              SizedBox(height: 15),
              TextFormField(
                keyboardType: TextInputType.number,
                controller: stockController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter the stock availability";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Stock Availability",
                  prefixIcon: Icon(Icons.align_vertical_bottom_outlined),
                ),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: descriptionController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter the product description";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Product Discription",
                  prefixIcon: Icon(Icons.pageview_rounded),
                ),
              ),
              SizedBox(height: 15),
              TextFormField(
                keyboardType: TextInputType.number,
                controller: priceController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter the product price";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Product Price",
                  prefixIcon: Icon(Icons.currency_rupee),
                ),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  if (form.currentState!.validate()) {
                    context.read<AdminProvider>().addProduct(
                      name: nameController.text,
                      category: categoryController.text,
                      stock: stockController.text,
                      description: descriptionController.text,
                      price: priceController.text,
                    );
                     ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("prooduct added successfully")),
                  );
                    Navigator.pop(context);
                  }
                 
                },
                child: Text("Add Product"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
