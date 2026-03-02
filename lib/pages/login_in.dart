import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/sing_up.dart';
import 'package:my_restaurent_app/pages/user_data.dart';
import 'package:my_restaurent_app/switch/navigation_bottom.dart';

class LoginIn extends StatefulWidget {
  const LoginIn({super.key});

  @override
  State<LoginIn> createState() => _LoginInState();
}

class _LoginInState extends State<LoginIn> {
  bool isHiden = true;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showError("Enter email and password");
      return;
    }

    // Check if signup info exists
    if (userData.isEmpty) {
      showError("No account found. Please sign up first.");
      return;
    }

    // Check login credentials
    if (userData["email"] != email || userData["password"] != password) {
      showError("Email or password is incorrect");
      return;
    }

    // Login success → go to bottom navigation
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const CustomBottom()),
    );
  }

  void showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: Image.asset("assets/images/carrot.png"),
                ),
              ),

              const SizedBox(height: 50),

              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text(
                  "Login",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text("Enter your email and password"),
              ),

              const SizedBox(height: 30),

              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text("Email"),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: "Enter your email",
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text("Password"),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: passwordController,
                  obscureText: isHiden,
                  decoration: InputDecoration(
                    hintText: "******",
                    suffixIcon: IconButton(
                      icon: Icon(
                        isHiden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          isHiden=!isHiden;
                        });
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Center(
                child: GestureDetector(
                  onTap: login,
                  child: Container(
                    width: 350,
                    height: 55,
                    decoration: BoxDecoration(
                      color: const Color(0xFF53B175),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Center(
                      child: Text(
                        "Log in",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SingUp()),
                      );
                    },
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Color(0xFF53B175),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}








// import 'package:flutter/material.dart';
// import 'package:my_restaurent_app/pages/sing_up.dart';

// import 'package:my_restaurent_app/switch/navigation_bottom.dart';

// class LoginIn extends StatelessWidget {
//   const LoginIn({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFCFCFC),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 60),
//                   child: Image.asset("assets/images/carrot.png"),
//                 ),
//               ),
//               SizedBox(height: 50),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Text(
//                   "Loging",
//                   style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Text("Enter your emaile and password"),
//               ),
//               SizedBox(height: 30),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Text("Email"),
//               ),
//               SizedBox(height: 0),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20, right: 20),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: "Enter your email",
//                     hintStyle: TextStyle(),
//                   ),
//                 ),
//               ),
          
//               SizedBox(height: 25),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Text("password"),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20, right: 20),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: "* * * * * * *",
//                     hintStyle: TextStyle(fontWeight: FontWeight.w700),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 10),
//               Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 250),
//                     child: TextButton(
//                       onPressed: () {},
//                       child: Text(
//                         "Forgot Password?",
//                         style: TextStyle(color: Colors.black87),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   Container(
//                     width: 350,
//                     height: 55,
//                     decoration: BoxDecoration(
//                       color: Color(0xFF53B175),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Center(
//                       child: InkWell(
//                         onTap: () {
//                           Navigator.push(context, MaterialPageRoute(builder: (_)=>CustomBottom()));
//                         },
//                         child: Text(
//                           "Log in",
//                           style: TextStyle(color: Colors.white, fontSize: 20),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(left: 80),
//                         child: Text(
//                           "Don't have an account?",
//                           style: TextStyle(fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(left: 5),
//                         child: InkWell(
//                           onTap: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (_)=>SingUp()));
//                           },
//                           child: Text(
//                             "Singup",
//                             style: TextStyle(
//                               color: Color(0xFF53B175),
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
