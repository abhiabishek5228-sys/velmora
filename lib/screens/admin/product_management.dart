import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';
import 'package:velmora_apk/screens/admin/product_add.dart';
import 'package:velmora_apk/screens/admin/product_edit.dart';

class ProductManagement extends StatefulWidget {
  const ProductManagement({super.key});

  @override
  State<ProductManagement> createState() => _ProductManagementState();
}

class _ProductManagementState extends State<ProductManagement> {
  @override
  Widget build(BuildContext context) {
    final provide = context.watch<AdminProvider>();
    return Scaffold(
      backgroundColor: Colors.purple[400],
      appBar: AppBar(
        backgroundColor: Colors.pink[200],
        title: Text(
          "Product List & Info",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductAdd()),
          );
        },
      ),
      body: ListView.builder(
        itemCount: provide.ProductList.length,
        itemBuilder: (context, index) {
          final product = provide.ProductList[index];
          return Card(
            color: Colors.pink[200],
            child: ListTile(
              onLongPress: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text(product["name"],),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product["description"]),
                          Text(product["price"]),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ProductEdit(index: index, product: product),
                              ),
                            );
                          },
                          child: Text("Edit product"),
                        ),
                        TextButton(
                          onPressed: () {
                            context.read<AdminProvider>().deleteproduct(index);
                            Navigator.pop(context);
                          },
                          child: Text("Delete product"),
                        ),
                      ],
                    );
                  },
                );
              },
              title: Text(product["name"]),
              subtitle: Column(
                children: [
                  Text(product["category"]),
                  Text(product["stock"]),
                  Text(product["description"]),
                ],
              ),
              trailing: Text(product["price"]),
            ),
          );
        },
      ),
    );
  }
}
