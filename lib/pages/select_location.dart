import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/login_in.dart';

class SelectLocation extends StatefulWidget {
  const SelectLocation({super.key});

  @override
  State<SelectLocation> createState() => _SelectLocationState();
}

class _SelectLocationState extends State<SelectLocation> {

  String? selectedZone;
  String? selectedArea;

  void submit() {
    if (selectedZone == null) {
      showError("Please select your zone");
      return;
    }

    if (selectedArea == null) {
      showError("Please select your area");
      return;
    }

    // If both selected → go next page
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginIn()),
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Padding(
                padding: const EdgeInsets.only(top: 10, left: 10),
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: Image.asset("assets/images/location.png", width: 250),
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  "Select Your Location",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "Switch on your location to stay in tune with\nwhat's happening in your area",
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 50),

              // Zone Dropdown
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: DropdownButtonFormField<String>(
                  value: selectedZone,
                  decoration: const InputDecoration(
                    labelText: "Your Zone",
                    suffixIcon: Icon(Icons.keyboard_arrow_down),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "Dayniile",
                      child: Text("Dayniile"),
                    ),
                    DropdownMenuItem(
                      value: "Hodan",
                      child: Text("Hodan"),
                    ),
                    DropdownMenuItem(
                      value: "Kaxda",
                      child: Text("Kaxda"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedZone = value;
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Area Dropdown
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: DropdownButtonFormField<String>(
                  value: selectedArea,
                  decoration: const InputDecoration(
                    labelText: "Your Area",
                    suffixIcon: Icon(Icons.keyboard_arrow_down),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "Shibis",
                      child: Text("Shibis"),
                    ),
                    DropdownMenuItem(
                      value: "Shangaani",
                      child: Text("Shangaani"),
                    ),
                    DropdownMenuItem(
                      value: "Dayniile",
                      child: Text("Dayniile"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedArea = value;
                    });
                  },
                ),
              ),

              const SizedBox(height: 90),

              Center(
                child: GestureDetector(
                  onTap: submit,
                  child: Container(
                    height: 60,
                    width: 300,
                    decoration: BoxDecoration(
                      color: const Color(0xFF53B175),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Center(
                      child: Text(
                        "Submit",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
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
// import 'package:my_restaurent_app/pages/login_in.dart';

// class SelectLocation extends StatelessWidget {
//   const SelectLocation({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFCFCFC),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // BACK BUTTON
//               Padding(
//                 padding: const EdgeInsets.only(top: 10, left: 10),
//                 child: IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   icon: const Icon(Icons.arrow_back_ios_new),
//                 ),
//               ),
//               const SizedBox(height: 20), // IMAGE
//               Center(
//                 child: Image.asset("assets/images/location.png", width: 250),
//               ),
//               SizedBox(height: 20),
//               Center(
//                 child: Text(
//                   "Select Your Logation",
//                   style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
//                 ),
//               ),
//               SizedBox(height: 10),
//               Center(
//                 child: Text(
//                   "Switch on your location to stay in tune with\nwhat's happaning in your erea",
//                   style: TextStyle(fontWeight: FontWeight.w300),
//                 ),
//               ),
//               SizedBox(height: 50),
          
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: DropdownButtonFormField<String>(
//                   decoration: const InputDecoration(
//                     labelText: "Your Zone",
          
//                     suffixIcon: Icon(
//                       Icons.keyboard_arrow_down,
//                     ), // fallaadh hoos u jeeda
//                   ),
//                   items: const [
//                     DropdownMenuItem(
//                       value: "dayniile A",
//                       child: Text("dayniile A"),
//                     ),
//                     DropdownMenuItem(value: "hodan B", child: Text("hodan B")),
//                     DropdownMenuItem(value: "kaxda C", child: Text("kaxda C")),
//                   ],
//                   onChanged: (value) {
//                     // halkan ayaad ka qabanaysaa value-ga la doortay
//                     print(value);
//                   },
//                 ),
//               ),
//               SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: DropdownButtonFormField<String>(
//                   decoration: const InputDecoration(
//                     labelText: "Your Erea",
          
//                     suffixIcon: Icon(
//                       Icons.keyboard_arrow_down,
//                     ), // fallaadh hoos u jeeda
//                   ),
//                   items: const [
//                     DropdownMenuItem(
//                       value: "dayniile A",
//                       child: Text("dayniile A"),
//                     ),
//                     DropdownMenuItem(value: "hodan B", child: Text("hodan B")),
//                     DropdownMenuItem(value: "kaxda C", child: Text("kaxda C")),
//                   ],
//                   onChanged: (value) {
//                     // halkan ayaad ka qabanaysaa value-ga la doortay
//                     print(value);
//                   },
//                 ),
//               ),
//               SizedBox(height: 90),
//               Center(
//                 child: Container(
//                   height: 60,
//                   width: 300,
//                   decoration: BoxDecoration(
//                     color: Color(0xFF53B175),
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   child: Center(
//                     child: InkWell(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (_)=>LoginIn()));
//                       },
//                       child: Text(
//                         "Submit",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
