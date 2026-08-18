import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:velmora_apk/screens/user/userlogin.dart';


import 'package:velmora_apk/providers/logic.dart';          // AdminProvider
 // UserProvider (NEW!)

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdminProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      // ✅ CRITICAL FIX: YOU MUST INCLUDE 'child' HERE!
      child: const MyApp(), 
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Userlogin(),
      // You can add routes later like this:
      // routes: {
      //   '/user_home': (context) => const UserHome(),
      //   '/user_register': (context) => const UserRegister(),
      // },
    );
  }
}