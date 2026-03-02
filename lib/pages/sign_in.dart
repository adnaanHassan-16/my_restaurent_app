import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/number.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image at top
            Image.asset(
              "assets/images/Mask Group.png",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
        
            const SizedBox(height: 30),
        
            // Text under image
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Get your groceries\nwith nector",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
        
              child: TextField(
               // readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => Number()),
                  );
                },
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Phone Number",
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Image.asset(
                      "assets/images/flag.png", // calanka
                      width: 24,
                      height: 24,
                    ),
                  ),
                  prefixText: "+252  ",
                  prefixStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Center(child: Text("Or connect with social media")),
            SizedBox(height: 30),
            Center(
              child: Container(
                height: 60,
                width: 350,
                decoration: BoxDecoration(
                  color: const Color(0xFF5383EC),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 20),
        
                    Image.asset("assets/images/google.png", width: 32),
        
                    // Text dhexda
                    Expanded(
                      child: Center(
                        child: Text(
                          "Continue with Google",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        
            SizedBox(height: 20),
            Center(
              child: Container(
                height: 60,
                width: 350,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A66AC),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 20),
        
                    Image.asset(
                      "assets/images/facebook.png",
                      width: 32,
                      color: Colors.white,
                    ),
        
                    Expanded(
                      child: Center(
                        child: Text(
                          "Continue with Facebook",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
