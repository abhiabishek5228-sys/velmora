import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';

class Totalusers extends StatefulWidget {
  const Totalusers({super.key});

  @override
  State<Totalusers> createState() => _TotalusersState();
}

class _TotalusersState extends State<Totalusers> {
  @override
  Widget build(BuildContext context) {
    print("Loading....");

    final provider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("User List"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: context.read<AdminProvider>().userslist.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text(
                provider.userslist[index]["Name"],
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text( provider.userslist[index]["uid"]),
            ),
          );
        },
      ),
    );
  }
}
