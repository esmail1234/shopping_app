import 'package:flutter/material.dart';
import 'package:shopping_app/screens/homepage.dart';
import 'package:shopping_app/screens/shopping_screen.dart';
import 'package:shopping_app/screens/sign_in_screen.dart';
import 'package:shopping_app/screens/sign_up_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home_Page(),
      routes: {
        Home_Page.routeName: (context) => const Home_Page(),
        SignInPage.routeName: (context) => const SignInPage(),
        SignUpPage.routeName: (context) => const SignUpPage(),
        ShoppingScreen.routeName: (context) => const ShoppingScreen(),
      },
    );
  }
}
