import 'dart:async';
import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/onbordin.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const Onbordin(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF53B175),
      body: Center(
        child: Image.asset(
          "assets/images/logo.png",
        ),
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:my_restaurent_app/pages/onbordin.dart';

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF53B175),
//       body: Center(
//         child: InkWell(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) =>  Onbordin(),
//               ),
//             );
//           },
//           child: Image.asset(
//             "assets/images/logo.png",
//           ),
//         ),
//       ),
//     );
//   }
// }

