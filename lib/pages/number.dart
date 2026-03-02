import 'dart:math';
import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/verifacation.dart';

class Number extends StatefulWidget {
  const Number({super.key});

  @override
  State<Number> createState() => _NumberState();
}

class _NumberState extends State<Number> {

  final TextEditingController phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // Generate 4 digit code
  String generateCode() {
    Random random = Random();
    int code = 1000 + random.nextInt(9000);
    return code.toString();
  }

  void validateAndContinue() {
    String number = phoneController.text.trim();

    // Check if empty
    if (number.isEmpty) {
      showError("Please enter your phone number");
      return;
    }

    // Check if only digits
    if (!RegExp(r'^[0-9]+$').hasMatch(number)) {
      showError("Only numbers are allowed");
      return;
    }

    // Check Somalia number (9 digits & start with 6)
    if (number.length != 9 || !number.startsWith("6")) {
      showError("Enter a valid Somalia number");
      return;
    }

    // If valid → generate code
    String code = generateCode();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Verifacation(
         
        ),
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

            // Back Button
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new),
            ),

            const SizedBox(height: 30),

            const Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Enter your mobile number",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text("Mobile Number",
                  style: TextStyle(color: Colors.black54)),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: phoneController,
                keyboardType: TextInputType.number,
                maxLength: 9,
                decoration: InputDecoration(
                  prefixText: "+252  ",
                  counterText: "",
                  border: const UnderlineInputBorder(),
                ),
              ),
            ),

            const Spacer(),

            Center(
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF53B175),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: IconButton(
                  onPressed: validateAndContinue,
                  icon: const Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: Colors.white,
                  ),
                ),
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
// import 'package:my_restaurent_app/pages/verifacation.dart';

// class Number extends StatelessWidget {
//   const Number({super.key});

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
//               "Enter your mobile number",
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
//             child: Text(
//               "Mobile Number",
//               style: TextStyle(color: Colors.black54),
//             ),
//           ),
//           SizedBox(height: 15),
//           Padding(
//             padding: const EdgeInsets.only(left: 20, right: 20),
//             child: TextField(
//               autofocus: true,
//               keyboardType: TextInputType.phone,
//               decoration: InputDecoration(
//                 prefixIcon: Padding(
//                   padding: const EdgeInsets.only(top: 8, bottom: 8, left: 0),
//                   child: Image.asset(
//                     "assets/images/flag.png",
//                     width: 20,
//                     height: 20,
//                   ),
//                 ),
//                 prefixText: "+252  ",
//                 prefixStyle: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 200),
//           Padding(
//             padding: const EdgeInsets.only(left: 320),
//             child: Container(
//               height: 60,
//               width: 60,
//               decoration: BoxDecoration(
//                 color: Color(0xFF53B175),
//                 borderRadius: BorderRadius.circular(30),
                
//               ),
//               child: IconButton(onPressed: (){
//                 Navigator.push(context, MaterialPageRoute(builder: (_)=>Verifacation()));
//               }, icon: Icon(Icons.arrow_forward_ios_outlined,color: Colors.white,)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
