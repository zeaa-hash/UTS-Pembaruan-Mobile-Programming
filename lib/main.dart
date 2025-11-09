import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/cart_page.dart';
import 'pages/profile_page.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodie Market',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.grey.shade50,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Roboto', fontSize: 16),
        ),
      ),
      // Tentukan halaman awal
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(), // Halaman login
        '/dashboard': (context) => const DashboardPage(), // Halaman utama
        '/cart': (context) =>
            const CartPage(cartItems: []), // Halaman keranjang
        '/profile': (context) => const ProfilePage(), // Halaman profil
      },
    );
  }
}
