import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/providers/logic.dart';
import 'package:velmora_apk/screens/admin/admindash.dart';
import 'package:velmora_apk/widgets/coustombutton.dart';
import 'package:velmora_apk/widgets/reusable_textfieldwidget.dart';

class Adminlogin extends StatefulWidget {
  const Adminlogin({super.key});

  @override
  State<Adminlogin> createState() => _AdminloginState();
}

class _AdminloginState extends State<Adminlogin> {
  final formkey = GlobalKey<FormState>();

  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (!formkey.currentState!.validate()) return;

    final provider = context.read<AdminProvider>();

    final result = await provider.loginAdmin(
      emailAddress: emailcontroller.text.trim(),
      password: passwordcontroller.text.trim(),
    );

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login Successful"),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate Here
      // Navigator.pushReplacement(...)
      // abhi write the navigation logic code here to the dashboard

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Admindash()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdminProvider>();

    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: const CircleAvatar(
            backgroundImage: AssetImage("assets/images/circle.png"),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.help_outline_rounded),
          ),
        ],
        title: const Text(
          "Velmora",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 25,
          ),
        ),
      ),
      body: Form(
        key: formkey,
        child: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 55),
                child: Text(
                  "Welcome Admin",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    color: Colors.pinkAccent,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              Container(
                height: 455,
                width: 350,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 0.8,
                      spreadRadius: 0.1,
                      offset: Offset(0.4, 0.2),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 60,
                            backgroundImage: AssetImage(
                              "assets/images/circle.png",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          MyWidget(
                            controller: emailcontroller,
                            obscureText: false,
                            labeltext: "Email",
                            prefixicon: const Icon(Icons.mail),

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Email is required";
                              }

                              final emailRegex = RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              );

                              if (!emailRegex.hasMatch(value.trim())) {
                                return "Enter a valid email";
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 25),

                          MyWidget(
                            controller: passwordcontroller,
                            obscureText: context.read<AdminProvider>().eye,
                            labeltext: "Password",

                            prefixicon: const Icon(Icons.lock),

                            suffixIcon: IconButton(
                              onPressed: () {
                                context.read<AdminProvider>().open();
                              },
                              icon: Icon(Icons.remove_red_eye),
                            ),

                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Password is required";
                              }

                              if (value.length < 8) {
                                return "Minimum 8 characters";
                              }

                              if (!RegExp(r'[A-Z]').hasMatch(value)) {
                                return "Add one uppercase letter";
                              }

                              if (!RegExp(r'[0-9]').hasMatch(value)) {
                                return "Add one number";
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 30),

                          provider.isLoading
                              ? const CircularProgressIndicator()
                              : Coustombutton(
                                  text: "Login",
                                  onPressed: login,
                                  theame: const Color.fromARGB(
                                    255,
                                    227,
                                    97,
                                    233,
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
