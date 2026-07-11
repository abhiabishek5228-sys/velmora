import 'package:flutter/material.dart';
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
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                children: [
                  CircleAvatar(child: Icon(Icons.child_friendly)),
                  Text("ADMIN PANAL"),
                ],
              ),
            ),
            Coustomtile(
              leading: Icons.production_quantity_limits,
              tittle: "Product Management",
              sub: "view,add,edit and delete products", arrow: null,
             
            ),
            Coustomtile(
              leading: Icons.category_outlined,
              tittle: "Category Management",
              sub: "view,add,edit and delete category",
              arrow: null
            ),
            Coustomtile(
              leading: Icons.shopping_cart,
              tittle: "Order Management",
              sub: "accept,reject and mark orders as delivered",
              arrow: null
            ),
            Coustomtile(
              leading: Icons.person,
              tittle: "User Management",
              sub: "View registered users.",
              arrow:null
            ),
            Coustomtile(
              leading: Icons.report_gmailerrorred,
              tittle: "Reports",
              sub: "Display total users, products, orders and pending orders",
              arrow:null
            ),
            Spacer(),

            Coustomtile(
              leading: Icons.settings,
              tittle: "Settings",
              sub: "Admin Setting and Logout",
              arrow:null
            ),

            
          ],
        ),
      ),
      body: ListView(
        children: [
          Column(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Totalusers()),
                  );
                },
                child: Card(
                  child: Coustomtile(
                    leading: Icons.person,
                    tittle: "Total Users",
                    sub: "Total users and there details",
                    arrow: null,
                  ),
                ),
              ),
              Coustomtile(
                leading: Icons.shopping_cart,
                tittle: "Total Orders",
                sub: "Total Oredrs and Details",
                arrow: null,
              ),
              Coustomtile(
                leading: Icons.production_quantity_limits,
                tittle: "Total Products",
                sub: "Total Products and Stocks Details",
                arrow: null,
              ),
              Coustomtile(
                leading: Icons.contact_mail,
                tittle: "Complaints and Informations",
                sub:
                    "Total Complaints and Informations from the users and Shops",
                arrow: null,
              ),
              Coustomtile(
                leading: Icons.attach_money,
                tittle: "Total Revenue",
                sub: "Total Revenue from Users and Shops",
                arrow: null,
              ),
            ],
          ),
        ],
      ),
      appBar: AppBar(
        title: Text("Admin Dashboard"),
        actions: [CircleAvatar()],
        centerTitle: true,
        animateColor: true,
      ),
    );
  }
}
