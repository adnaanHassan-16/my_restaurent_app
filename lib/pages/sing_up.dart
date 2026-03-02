import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/login_in.dart';
import 'package:my_restaurent_app/pages/user_data.dart';

class SingUp extends StatefulWidget {
  const SingUp({super.key});

  @override
  State<SingUp> createState() => _SingUpState();
}

class _SingUpState extends State<SingUp> {
  bool isHidden = true;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void signup() {
    String username = usernameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // Validation
    if (username.isEmpty) {
      showError("Please enter username");
      return;
    }

    if (email.isEmpty) {
      showError("Please enter email");
      return;
    }

    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      showError("Enter a valid email");
      return;
    }

    if (password.isEmpty) {
      showError("Please enter password");
      return;
    }

    if (password.length < 6) {
      showError("Password must be at least 6 characters");
      return;
    }

    // Save info globally
    userData = {"username": username, "email": email, "password": password};

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Signup successful! Please login.")),
    );

    // Go to Login page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginIn()),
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
                  "Sign Up",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text("Enter your credentials to continue"),
              ),

              const SizedBox(height: 30),

              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text("Username"),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    hintText: "Enter your name",
                  ),
                ),
              ),

              const SizedBox(height: 20),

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
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "......",
                    hintStyle: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isHidden ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          isHidden = !isHidden;
                        });
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Center(
                child: GestureDetector(
                  onTap: signup,
                  child: Container(
                    width: 350,
                    height: 55,
                    decoration: BoxDecoration(
                      color: const Color(0xFF53B175),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Center(
                      child: Text(
                        "Sign Up",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}







// import 'package:flutter/material.dart';

// class SingUp extends StatelessWidget {
//   const SingUp({super.key});

//   @override
//   Widget build(BuildContext context) {
//       return Scaffold(
//       backgroundColor: const Color(0xFFFCFCFC),
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Padding(
//                 padding: const EdgeInsets.only(top: 60),
//                 child: Image.asset("assets/images/carrot.png"),
//               ),
//             ),
//             SizedBox(height: 50),
//             Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Text(
//                 "Sing Up",
//                 style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Text("Enter your credentials to continue"),
//             ),
//               SizedBox(height: 30),
//             Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Text("Username"),
//             ),
//             SizedBox(height: 0),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20),
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: "Enter your name",
//                   hintStyle: TextStyle(),
//                 ),
//               ),
//             ),
//             SizedBox(height: 30),
//             Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Text("Email"),
//             ),
//             SizedBox(height: 0),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20),
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: "Enter your email",
//                   hintStyle: TextStyle(),
//                 ),
//               ),
//             ),

//             SizedBox(height: 25),
//             Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Text("password"),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20),
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: "* * * * * * *",
//                   hintStyle: TextStyle(fontWeight: FontWeight.w700),
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 250),
//                   child: TextButton(
//                     onPressed: () {},
//                     child: Text(
//                       "Forgot Password?",
//                       style: TextStyle(color: Colors.black87),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Container(
//                   width: 350,
//                   height: 55,
//                   decoration: BoxDecoration(
//                     color: Color(0xFF53B175),
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   child: Center(
//                     child: InkWell(
//                       onTap: () {
                        
//                       },
//                       child: Text(
//                         "Log in",
//                         style: TextStyle(color: Colors.white, fontSize: 20),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 80),
//                       child: Text(
//                         "Already have an account?",
//                         style: TextStyle(fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 5),
//                       child: InkWell(
//                         onTap: () {
                          
//                         },
//                         child: Text(
//                           "Singup",
//                           style: TextStyle(
//                             color: Color(0xFF53B175),
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }