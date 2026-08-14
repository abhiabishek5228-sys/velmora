import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Admin logic
class AdminProvider extends ChangeNotifier {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  bool isLoading = false;
  bool eye = true;
  List<Map<String, dynamic>> ProductList = [];

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  // Get all products ordered by creation date
  Stream<QuerySnapshot> getProducts() {
    return FirebaseFirestore.instance
        .collection("products")
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  // Get products by category
  Stream<QuerySnapshot> getProductsByCategory(String category) {
    return firestore
        .collection("products")
        .where("category", isEqualTo: category)
        .snapshots();
  }

  // Delete a product
  Future<void> deleteproduct(String docId) async {
    await FirebaseFirestore.instance.collection("products").doc(docId).delete();
  }

  // Admin login
  Future<String?> loginAdmin({
    required String emailAddress,
    required String password,
  }) async {
    try {
      _setLoading(true);
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );
      return null; // Login successful
    } on FirebaseAuthException catch (e) {
      return e.message.toString(); // Login failed
    } catch (e) {
      return e.toString(); // Any other failure
    } finally {
      _setLoading(false);
    }
  }

  // Toggle password visibility
  void open() {
    eye = !eye;
    notifyListeners();
  }

  // Static user list (mock data – replace with real Firestore data later)
  List userslist = [
    {
      "Name": "Alan Thomas",
      "uid": "1001",
      "register date": "01/02/2026",
      "Email": "alan34@gmail.com",
      "phone": "1236549875",
      "address": "####(H)#### po #### ",
      "pin": "231456",
    },
    {
      "Name": "Arjun",
      "uid": "1002",
      "register date": "07/02/2026",
      "Email": "arjun15@gmail.com",
      "Phone": "12345678910",
      "address": "####(H)#### po #### ",
      "pin": "581643",
    },
    {
      "Name": "Gokul",
      "uid": "1003",
      "register date": "01/12/2026",
      "Phone": "7894561238",
      "Email": "gokul78@gmail.com",
      "address": "####(H)#### po #### ",
      "pin": "451286",
    },
  ];

  // Add a new product
  Future<void> addProduct({
    required String name,
    required String category,
    required String description,
    required String price,
    required String stock,
  }) async {
    await firestore.collection("products").add({
      "name": name,
      "category": category,
      "description": description,
      "price": price,
      "stock": stock,
      "createdAt": Timestamp.now(),
    });
  }

  // Edit an existing product
  Future<void> editproduct({
    required String docId,
    required String name,
    required String category,
    required String stock,
    required String description,
    required String price,
  }) async {
    await firestore.collection("products").doc(docId).update({
      "name": name,
      "category": category,
      "stock": stock,
      "description": description,
      "price": price,
    });
  }

  // ---- Category Management ----

  // Get all categories
  Stream<QuerySnapshot> getCategories() {
    return firestore
        .collection("categories")
        .orderBy("name", descending: false)
        .snapshots();
  }

  // Add a new category
  Future<void> addCategory(String name) async {
    await firestore.collection("categories").add({
      "name": name,
      "createdAt": Timestamp.now(),
    });
  }

  // Delete a category
  Future<void> deleteCategory(String docId) async {
    await firestore.collection("categories").doc(docId).delete();
  }

  // Update a category name
  Future<void> updateCategory(String docId, String newName) async {
    await firestore.collection("categories").doc(docId).update({
      "name": newName,
    });
  }

  Future<void> removeFromCategory(String docId) async {
    await firestore.collection("products").doc(docId).update({"category": ""});
  }

  Future<void> changeProductCategory({
    required String docId,
    required String category,
  }) async {
    await firestore.collection("products").doc(docId).update({
      "category": category,
    });
  }

  // Add this inside AdminProvider
  Future<void> seedDefaultCategories() async {
    final List<String> defaultCategories = [
      "Skin Care",
      "Feeding",
      "Dress",
      "Diapers",
      "Medicines",
      "For Mother",
      "Toys",
      "Bath & Hygiene",
      "Accessories",
      "Velmora Special Items",
    ];

    // Check if categories collection already has documents
    final snapshot = await firestore.collection("categories").limit(1).get();
    if (snapshot.docs.isNotEmpty) return; // Already seeded

    for (final cat in defaultCategories) {
      await firestore.collection("categories").add({
        "name": cat,
        "createdAt": Timestamp.now(),
      });
    }
  }
  Future<void> logout() async {
  await FirebaseAuth.instance.signOut();
}
}
