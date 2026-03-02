import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/select_location.dart';

class Verifacation extends StatefulWidget {
  const Verifacation({super.key});

  @override
  State<Verifacation> createState() => _VerifacationState();
}

class _VerifacationState extends State<Verifacation> {

  final TextEditingController codeController = TextEditingController();

  void goNext() {
    String code = codeController.text.trim();

    // Check if empty
    if (code.isEmpty) {
      showError("Please enter the code");
      return;
    }

    // Must be 4 digits
    if (code.length != 4 || !RegExp(r'^[0-9]+$').hasMatch(code)) {
      showError("Enter valid 4-digit code");
      return;
    }

    // If valid → go next page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const SelectLocation(),
      ),
    );
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new),
            ),

            const SizedBox(height: 30),

            const Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Enter your 4-digit code",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Code",
                style: TextStyle(color: Colors.black54),
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: codeController,
                keyboardType: TextInputType.number,
                maxLength: 4,
                decoration: const InputDecoration(
                  hintText: "- - - -",
                  counterText: "",
                ),
              ),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Code resent (demo only)"),
                        ),
                      );
                    },
                    child: const Text(
                      "Resend Code",
                      style: TextStyle(
                        color: Color(0xFF53B175),
                        fontSize: 18,
                      ),
                    ),
                  ),

                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFF53B175),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: IconButton(
                      onPressed: goNext,
                      icon: const Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}






// import 'package:flutter/material.dart';
// import 'package:my_restaurent_app/pages/select_location.dart';

// class Verifacation extends StatelessWidget {
//   const Verifacation({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFFCFCFC),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ICON
//           Padding(
//             padding: const EdgeInsets.only(top: 30, left: 10),
//             child: IconButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               icon: const Icon(Icons.arrow_back_ios_new),
//             ),
//           ),
//           SizedBox(height: 30),
//           // TEXT
//           Padding(
//             padding: const EdgeInsets.only(top: 10, left: 20),
//             child: const Text(
//               "Enter your 4-digit code",
//               style: TextStyle(
//                 fontSize: 24,
//                 color: Colors.black,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//           SizedBox(height: 15),
//           Padding(
//             padding: const EdgeInsets.only(left: 20),
//             child: Text("Code", style: TextStyle(color: Colors.black54)),
//           ),
//           SizedBox(height: 1),
//           Padding(
//             padding: const EdgeInsets.only(left: 20, right: 20),
//             child: TextField(
//               autofocus: true,
//               keyboardType: TextInputType.phone,
//               decoration: InputDecoration(
//                 hintText: "- - - -",
//                 hintStyle: TextStyle(fontSize: 20),
//               ),
//             ),
//           ),
//           SizedBox(height: 200),

//           Padding(
//             padding: const EdgeInsets.only(left: 20, right: 20),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 InkWell(
//                   onTap: () {},
//                   child: Text(
//                     "Resend Code",
//                     style: TextStyle(color: Color(0xFF53B175), fontSize: 18),
//                   ),
//                 ),

//                 Container(
//                   height: 60,
//                   width: 60,
//                   decoration: BoxDecoration(
//                     color: Color(0xFF53B175),
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                   child: IconButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const SelectLocation(),
//                         ),
//                       );
//                     },
//                     icon: Icon(
//                       Icons.arrow_forward_ios_outlined,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
