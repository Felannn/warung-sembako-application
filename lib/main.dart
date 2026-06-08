import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'config/firebase_options.dart';

import 'pages/auth/login_page.dart';
import 'pages/product/add_product_page.dart';
import 'pages/product/product_page.dart';
import 'pages/admin/admin_page.dart';
import 'pages/cashier/cashier_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Warung Sembako",

      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),

      home: const LoginPage(),

      routes: {
        '/admin': (context) => const AdminPage(),
        '/cashier': (context) => const CashierPage(),
        '/products': (context) => const ProductPage(),
        '/add-product': (context) => const AddProductPage(),
      },
    );
  }
}
