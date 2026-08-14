import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';
import 'package:velmora_apk/screens/admin/adminlogin.dart'; // Import login screen
import 'package:velmora_apk/screens/admin/categorymanagement.dart';
import 'package:velmora_apk/screens/admin/product_management.dart';
import 'package:velmora_apk/screens/admin/totalusers.dart';
import 'package:velmora_apk/widgets/coustomtile.dart';

class Admindash extends StatefulWidget {
  const Admindash({super.key});

  @override
  State<Admindash> createState() => _AdmindashState();
}

class _AdmindashState extends State<Admindash> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[200],
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          CircleAvatar(
            backgroundImage: AssetImage("assets/images/circle.png"),
          ),
        ],
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: Colors.purple[400],
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage("assets/images/circle.png"),
                    radius: 40,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "ADMIN PANEL",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProductManagement()),
                );
              },
              child: Card(
                color: Colors.pink[200],
                child: Coustomtile(
                  leading: Icons.production_quantity_limits,
                  tittle: "Product Management",
                  sub: "view,add,edit and delete products",
                  arrow: null,
                ),
              ),
            ),
            const SizedBox(height: 15),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Categorymanagement()),
                );
              },
              child: Card(
                color: Colors.pink[200],
                child: Coustomtile(
                  leading: Icons.category_outlined,
                  tittle: "Category Management",
                  sub: "view,add,edit and delete category",
                  arrow: null,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Card(
              color: Colors.pink[200],
              child: Coustomtile(
                leading: Icons.shopping_cart,
                tittle: "Order Management",
                sub: "accept,reject and mark orders as delivered",
                arrow: null,
              ),
            ),
            const SizedBox(height: 15),
            Card(
              color: Colors.pink[200],
              child: Coustomtile(
                leading: Icons.person,
                tittle: "User Management",
                sub: "View registered users.",
                arrow: null,
              ),
            ),
            const SizedBox(height: 15),
            Card(
              color: Colors.pink[200],
              child: Coustomtile(
                leading: Icons.report_gmailerrorred,
                tittle: "Reports",
                sub: "Display total users, products, orders and pending orders",
                arrow: null,
              ),
            ),
            const Spacer(),
            //  Logout tile with dialog
            InkWell(
              onTap: () => _showLogoutDialog(context),
              child: Card(
                color: Colors.pink[200],
                child: Coustomtile(
                  leading: Icons.power_settings_new_outlined,
                  tittle: "Logout",
                  sub: "",
                  arrow: null,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: SafeArea(
          child: ListView(
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Totalusers()),
                  );
                },
                child: Card(
                  color: Colors.purple[400],
                  child: Coustomtile(
                    leading: Icons.person,
                    tittle: "Total Users",
                    sub: "Total users and there details",
                    arrow: null,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Totalusers()),
                  );
                },
                child: Card(
                  color: Colors.purple[400],
                  child: Coustomtile(
                    leading: Icons.shopping_cart,
                    tittle: "Total Orders",
                    sub: "Total Orders and Details",
                    arrow: null,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Card(
                color: Colors.purple[400],
                child: Coustomtile(
                  leading: Icons.production_quantity_limits,
                  tittle: "Total Products",
                  sub: "Total Products and Stocks Details",
                  arrow: null,
                ),
              ),
              const SizedBox(height: 15),
              Card(
                color: Colors.purple[400],
                child: Coustomtile(
                  leading: Icons.contact_mail,
                  tittle: "Complaints and Informations",
                  sub: "Total Complaints and Informations from the users and Shops",
                  arrow: null,
                ),
              ),
              const SizedBox(height: 15),
              Card(
                color: Colors.purple[400],
                child: Coustomtile(
                  leading: Icons.attach_money,
                  tittle: "Total Revenue",
                  sub: "Total Revenue from Users and Shops",
                  arrow: null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //  Logout confirmation dialog
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx); // close dialog
              // Perform logout using provider
              await context.read<AdminProvider>().logout();
              if (!context.mounted) return;
              // Navigate to login screen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Adminlogin()),
              );
            },
            child: const Text(
              "Logout",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}