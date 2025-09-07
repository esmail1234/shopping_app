import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  static const String routeName = '/shopping_screen';

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  final PageController _pageController = PageController();

  // قائمة منتجات
  final List<Map<String, dynamic>> products = [
    {"name": "Shoes 1", "price": 50, "image": "assets/images/shoes1.jpg"},
    {"name": "Shoes 2", "price": 60, "image": "assets/images/shoes2.jpg"},
    {"name": "Shoes 3", "price": 70, "image": "assets/images/shoes3.jpg"},
    {"name": "Shoes 4", "price": 55, "image": "assets/images/shoes4.jpg"},
    {"name": "Shoes 5", "price": 65, "image": "assets/images/shoes5.jpg"},
    {"name": "Shoes 6", "price": 80, "image": "assets/images/shoes6.jpg"},
    {"name": "Shoes 7", "price": 90, "image": "assets/images/shoes7.jpg"},
    {"name": "Shoes 8", "price": 45, "image": "assets/images/shoes8.jpg"},
    {"name": "Shoes 9", "price": 100, "image": "assets/images/shoes9.jpg"},
    {"name": "Shoes 10", "price": 85, "image": "assets/images/shoes10.jpg"},
    {"name": "Shoes 11", "price": 95, "image": "assets/images/shoes11.jpg"},
    {"name": "Shoes 12", "price": 110, "image": "assets/images/shoes12.jpg"},
    {"name": "Shoes 13", "price": 120, "image": "assets/images/shoes13.jpg"},
    {"name": "Shoes 14", "price": 130, "image": "assets/images/shoes14.jpg"},
  ];

  // قائمة عروض خاصة (Hot Offers)
  final List<Map<String, dynamic>> hotOffers = [
    {"title": "Discount 20% on Shoes 1", "image": "assets/images/shoes1.jpg"},
    {"title": "Buy 1 Get 1 Free (Shoes 3)", "image": "assets/images/shoes3.jpg"},
    {"title": "Flat 50% OFF Shoes 6", "image": "assets/images/shoes6.jpg"},
    {"title": "Special Offer on Shoes 9", "image": "assets/images/shoes9.jpg"},
    {"title": "Shoes 12 Limited Offer", "image": "assets/images/shoes12.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Our Products",
          style: TextStyle(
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

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// -------- Featured Products (PageView) --------
            SizedBox(
              height: 220,
              child: PageView(
                controller: _pageController,
                children: [
                  Image.asset("assets/images/shoes1.jpg", fit: BoxFit.cover),
                  Image.asset("assets/images/shoes2.jpg", fit: BoxFit.cover),
                  Image.asset("assets/images/shoes3.jpg", fit: BoxFit.cover),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: 3,
                effect: const ExpandingDotsEffect(
                  activeDotColor: Colors.purple,
                  dotHeight: 8,
                  dotWidth: 8,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// -------- Products Grid (GridView) --------
            Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // صف فيه منتجين
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12)),
                            child: Image.asset(
                              product["image"],
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "${product["name"]}   \$${product["price"]}",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        IconButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "${product["name"]} added to cart 🛒"),
                                duration: const Duration(seconds: 2),
                                backgroundColor: Colors.purple,
                              ),
                            );
                          },
                          icon: const Icon(Icons.add_shopping_cart,
                              color: Colors.purple, size: 24),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// -------- Hot Offers (ListView.builder) --------
            const Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "🔥 Hot Offers",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: hotOffers.length,
              itemBuilder: (context, index) {
                final offer = hotOffers[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.asset(offer["image"], width: 60, fit: BoxFit.cover),
                    title: Text(
                      offer["title"],
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    trailing: const Icon(Icons.local_offer,
                        color: Colors.purple),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
