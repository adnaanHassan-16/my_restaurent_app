import 'package:flutter/material.dart';
import 'package:my_restaurent_app/switch/cart.dart';
import 'package:my_restaurent_app/switch/explore.dart';
import 'package:my_restaurent_app/switch/favorite.dart';
import 'package:my_restaurent_app/switch/home_screen.dart';
import 'package:my_restaurent_app/switch/profile.dart';

class CustomBottom extends StatefulWidget {
  const CustomBottom({super.key});

  @override
  State<CustomBottom> createState() => _CustomBottomState();
}

class _CustomBottomState extends State<CustomBottom> {
  int currentIndex = 0;

  final pages = [
    HomeScreen(),

    const Explore(),
    const Cart(),
    const Favorite(),
    const Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF53B175),
        unselectedItemColor: Colors.black,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/images/store 1.png")), label: "Shope"),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/images/explor icon.png"),
              size: 24,
              
            ),
            label: "Explore",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorite",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: "Profile",
          ),
        ],
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
