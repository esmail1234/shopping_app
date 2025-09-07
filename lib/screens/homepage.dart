import 'package:flutter/material.dart';
import 'package:shopping_app/screens/sign_in_screen.dart';
import 'package:shopping_app/screens/sign_up_screen.dart';
import 'package:shopping_app/widgets/custom_animation_for_button.dart';

class Home_Page extends StatefulWidget {
  const Home_Page({super.key});
  static const String routeName = '/homepage';

  @override
  State<Home_Page> createState() => _Home_PageState();
}

class _Home_PageState extends State<Home_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Shopping App",
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2,
            fontFamily: "Roboto",
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
        elevation: 0,
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // الصور داخل GridView
            SizedBox(
              height: 200, // ارتفاع الشبكة
              child: GridView(
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // عمودين
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                children: [
                  Container(
                    color: Colors.grey[200],
                    child: Image.asset(
                      "assets/images/shoes.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    color: Colors.grey[200],
                    child: Image.network(
                      "https://images.unsplash.com/photo-1549298916-b41d501d3772?q=80&w=1112&auto=format&fit=crop",
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            AnimationButton( 
              text: "Sign In",
              page: const SignInPage(),
              color: Colors.purple,
            ),

            const SizedBox(height: 20),

            AnimationButton(
              text: "Sign Up",
              page: const SignUpPage(),
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }
}

