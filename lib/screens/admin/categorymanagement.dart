import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';
import 'package:velmora_apk/screens/admin/category_details.dart';

class Categorymanagement extends StatefulWidget {
  const Categorymanagement({super.key});

  @override
  State<Categorymanagement> createState() => _CategorymanagementState();
}

class _CategorymanagementState extends State<Categorymanagement> {
  @override
  Widget build(BuildContext context) {
    final provider = context.read<AdminProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        centerTitle: true,
        backgroundColor: Colors.pink[300],
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddCategoryDialog(context),
          ),
        ],
      ),
      backgroundColor: Colors.purple[300],
      body: StreamBuilder<QuerySnapshot>(
        stream: provider.getCategories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No categories yet"));
          }

          final categories = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final doc = categories[index];
              final data = doc.data() as Map<String, dynamic>;
              final categoryName = data["name"] ?? "";

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          CategoryDetails(categoryName: categoryName),
                    ),
                  );
                },
                child: Card(
                  color: Colors.pink[100],
                  child: ListTile(
                    leading: const Icon(Icons.category),
                    title: Text(categoryName),
                    subtitle: StreamBuilder<QuerySnapshot>(
                      stream: provider.getProductsByCategory(categoryName),
                      builder: (context, productSnap) {
                        if (!productSnap.hasData) {
                          return const Text("0 products");
                        }
                        final count = productSnap.data!.docs.length;
                        return Text("$count products");
                      },
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showEditCategoryDialog(
                            context,
                            doc.id,
                            categoryName,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteCategory(context, doc.id),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Helper: dialog to add category
  void _showAddCategoryDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Category"),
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

  // Helper: dialog to edit category
  void _showEditCategoryDialog(
    BuildContext context,
    String docId,
    String currentName,
  ) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Category"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "New category name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final newName = controller.text.trim();
              if (newName.isNotEmpty && newName != currentName) {
                await context.read<AdminProvider>().updateCategory(
                  docId,
                  newName,
                );
                if (!context.mounted) return;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Category updated to '$newName'")),
                );
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  // Delete category with confirmation
  void _deleteCategory(BuildContext context, String docId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Category?"),
        content: const Text(
          "This will remove the category. Products in this category will still exist but won't have a category assigned.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await context.read<AdminProvider>().deleteCategory(docId);
              if (!context.mounted) return;
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Category deleted")));
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}
