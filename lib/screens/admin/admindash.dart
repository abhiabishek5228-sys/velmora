import 'package:flutter/material.dart';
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
      appBar: AppBar(backgroundColor: Colors.pinkAccent,
        title: Text("Admin Dashboard",style: TextStyle(color: Colors.white),),
        actions: [
          CircleAvatar(backgroundImage: AssetImage("assets/images/circle.png")),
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
                  SizedBox(height: 20),
                  Text(
                    "ADMIN PANAL",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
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
            SizedBox(height: 15),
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
            SizedBox(height: 15),
            Card(
              color: Colors.pink[200],
              child: Coustomtile(
                leading: Icons.shopping_cart,
                tittle: "Order Management",
                sub: "accept,reject and mark orders as delivered",
                arrow: null,
              ),
            ),
            SizedBox(height: 15),
            Card(
              color: Colors.pink[200],
              child: Coustomtile(
                leading: Icons.person,
                tittle: "User Management",
                sub: "View registered users.",
                arrow: null,
              ),
            ),
            SizedBox(height: 15),
            Card(
              color: Colors.pink[200],
              child: Coustomtile(
                leading: Icons.report_gmailerrorred,
                tittle: "Reports",
                sub: "Display total users, products, orders and pending orders",
                arrow: null,
              ),
            ),
            Spacer(),

            InkWell(
              child: Card(
                color: Colors.pink[200],
                child: Coustomtile(
                  leading: Icons.settings,
                  tittle: "Settings",
                  sub: "Admin Setting and Logout",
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
              SizedBox(height: 15),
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
                    sub: "Total Oredrs and Details",
                    arrow: null,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Card(
                color: Colors.purple[400],
                child: Coustomtile(
                  leading: Icons.production_quantity_limits,
                  tittle: "Total Products",
                  sub: "Total Products and Stocks Details",
                  arrow: null,
                ),
              ),
              SizedBox(height: 15),
              Card(
                color: Colors.purple[400],
                child: Coustomtile(
                  leading: Icons.contact_mail,
                  tittle: "Complaints and Informations",
                  sub:
                      "Total Complaints and Informations from the users and Shops",
                  arrow: null,
                ),
              ),
              SizedBox(height: 15),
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
}
