import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

//admin logic
class AdminProvider extends ChangeNotifier {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  bool isLoading = false;
  bool eye = true;
  List<Map<String, dynamic>> ProductList = [];
  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
Stream<QuerySnapshot> getProducts() {
  return FirebaseFirestore.instance
      .collection("products")
      .orderBy("createdAt", descending: true)
      .snapshots();
}

Future<void> deleteproduct(String docId) async {
  await FirebaseFirestore.instance
      .collection("products")
      .doc(docId)
      .delete();
}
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

      return null; // Login Successful
    } on FirebaseAuthException catch (e) {
      return e.message.toString(); // login failed
    } catch (e) {
      return e.toString(); // any other failed reason
    } finally {
      _setLoading(false);
    }
  }

  // abhi eye logic eviday type chaytho

  void open() {
    eye = !eye;

    notifyListeners();
  }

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

 
}
