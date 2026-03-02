import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  // Helper for menu items
  Widget menuItem(IconData icon, String title, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, size: 30),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 20),
          onTap: onTap,
        ),
        const Divider(height: 1),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Profile header
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 40),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(
                      "assets/images/profile picture.jpg",
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Text(
                              "Adnaan Hassan",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(Icons.edit, color: Color(0xFF53B175)),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "adnaanhassan@gmail.com",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Divider(),

            // Menu items
            Expanded(
              child: ListView(
                children: [
                  menuItem(Icons.shopping_bag_outlined, "Orders", () {}),
                  menuItem(Icons.card_membership_outlined, "My Details", () {}),
                  menuItem(Icons.place_outlined, "Delivery Address", () {}),
                  menuItem(Icons.payment_outlined, "Payment Methods", () {}),
                  menuItem(Icons.local_offer_outlined, "Promo Code", () {}),
                  menuItem(
                    Icons.notifications_outlined,
                    "Notifications",
                    () {},
                  ),
                  menuItem(Icons.help_outline, "Help", () {}),
                  menuItem(Icons.info_outline, "About", () {}),
                  const SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.logout, color: Colors.green),
                          label: const Text(
                            "Log Out",
                            style: TextStyle(color: Colors.green, fontSize: 18),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[300],
                            minimumSize: const Size(double.infinity, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// class Profile extends StatefulWidget {
//   const Profile({super.key});

//   @override
//   State<Profile> createState() => _ProfileState();
// }

// class _ProfileState extends State<Profile> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20, top: 40),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CircleAvatar(
//                     radius: 40,
//                     backgroundImage: AssetImage(
//                       "assets/images/profile picture.jpg",
//                     ),
//                   ),

//                   SizedBox(width: 20),

//                   Expanded(
//                     child: Padding(
//                       padding: const EdgeInsets.only(top: 10),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Name + Icon hal line
//                           Row(
//                             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 "Adnaan Hassan",
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(width: 10),
//                               Icon(Icons.edit, color: Color(0xFF53B175)),
//                             ],
//                           ),
//                           // Email hoos yaal
//                           Text(
//                             "adnaanhassan@gmail.com",
//                             style: TextStyle(color: Colors.grey[700]),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.shopping_bag_outlined, size: 25),
//                   SizedBox(width: 20),
//                   Text(
//                     "Orders",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 255),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.card_membership_outlined, size: 25),
//                   SizedBox(width: 20),
//                   Text(
//                     "My Detailes",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 220),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.place_outlined, size: 30),
//                   SizedBox(width: 15),
//                   Text(
//                     "Delivery Address",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 180),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.payment_outlined, size: 27),
//                   SizedBox(width: 15),
//                   Text(
//                     "Payment Methodes",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 165),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.local_offer_outlined, size: 30),
//                   SizedBox(width: 20),
//                   Text(
//                     "Promo Cord",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 210),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.notifications_outlined, size: 35),
//                   SizedBox(width: 20),
//                   Text(
//                     "Notifications",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 200),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.help_outline, size: 30),
//                   SizedBox(width: 20),
//                   Text(
//                     "Help",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 266),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5),
//             Divider(),
//             SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 10),
//               child: Row(
//                 children: [
//                   Icon(Icons.info_outline, size: 30),
//                   SizedBox(width: 20),
//                   Text(
//                     "About",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(width: 257),
//                   Icon(Icons.arrow_forward_ios_outlined, size: 20),
//                 ],
//               ),
//             ),
//             SizedBox(height: 5,),
//             Divider(),
//             SizedBox(height: 50),
//             Container(
//               height: 70,
//               width: 350,
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 25,left: 20),
//                     child: Icon(Icons.arrow_forward,color: Colors.green,),
//                   ),
//                 SizedBox(width: 70,),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 12),
//                     child: TextButton(onPressed: (){}, child: Text("Log Out",style: TextStyle(color: Colors.green,fontSize: 20),)),
//                   )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
