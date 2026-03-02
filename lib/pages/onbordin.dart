import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/sign_in.dart';

class Onbordin extends StatelessWidget {
  const Onbordin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset("assets/images/man.png", fit: BoxFit.fill),
          ),
          Positioned(
            bottom: 100,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Image.asset("assets/images/logo1.png"),
                SizedBox(height: 15),
                Text(
                  "Welcome\nto our store",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Get your groceries in as fast as one hour",
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 20),
                Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Color(0xFF53B175),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context,MaterialPageRoute(builder: (_)=>SignIn()));
                      },
                      child: Text(
                        "Get Started",
                        style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
