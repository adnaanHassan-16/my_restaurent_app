import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/order_accepted_page.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 20, top: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Checkout",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Divider(thickness: 0.3),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                Text(
                  "Delivery",
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
                SizedBox(width: 170),
                Text(
                  "Select Methode",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios_outlined, size: 16),
              ],
            ),
          ),
          SizedBox(height: 10),
          Divider(thickness: 0.3),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                Text(
                  "Pament",
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
                SizedBox(width: 170),
                Text(
                  "Select Methode",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios_outlined, size: 16),
              ],
            ),
          ),
          SizedBox(height: 10),
          Divider(thickness: 0.3),
          SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                Text(
                  "Promo Code",
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
                SizedBox(width: 150),
                Text(
                  "Pick Discount",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios_outlined, size: 16),
              ],
            ),
          ),
          SizedBox(height: 10),
          Divider(thickness: 0.3),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                Text(
                  "Totol Cost",
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
                SizedBox(width: 215),
                Text(
                  "\$13.99",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios_outlined, size: 16),
              ],
            ),
          ),
          SizedBox(height: 10),
          Divider(thickness: 0.3),
          SizedBox(height: 100),
          Center(
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => OrderAcceptedPage()),
                );
              },
              child: Container(
                height: 65,
                width: 350,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xFF53B175),
                ),
                child: Center(
                  child: Text(
                    "Place Order",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}














// import 'package:flutter/material.dart';

// class CheckoutPage extends StatefulWidget {
//   const CheckoutPage({super.key});

//   @override
//   State<CheckoutPage> createState() => _CheckoutPageState();
// }

// class _CheckoutPageState extends State<CheckoutPage> {
//   // State variables to hold selections
//   String _deliveryMethod = "Select Method";
//   String _paymentMethod = "Select Method";

//   // Function to show the selection bottom sheet
//   void _showSelectionSheet(String title, List<String> options, Function(String) onSelected) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//               const Divider(),
//               ...options.map((option) => ListTile(
//                     title: Text(option),
//                     trailing: const Icon(Icons.check_circle_outline),
//                     onTap: () {
//                       onSelected(option);
//                       Navigator.pop(context);
//                     },
//                   )),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // Use MediaQuery to define height, but wrap in SingleChildScrollView for safety
//       height: MediaQuery.of(context).size.height * 0.7,
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
//       ),
//       child: Column(
//         children: [
//           // Header Section
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Checkout",
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
//                 ),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context), 
//                   icon: const Icon(Icons.close)
//                 ),
//               ],
//             ),
//           ),
//           const Divider(height: 1),

//           // Selection Rows
//           _buildCheckoutTile(
//             label: "Delivery",
//             value: _deliveryMethod,
//             onTap: () => _showSelectionSheet(
//               "Delivery Method", 
//               ["Standard Delivery", "Next Day Air", "Store Pickup"], 
//               (val) => setState(() => _deliveryMethod = val)
//             ),
//           ),
          
//           _buildCheckoutTile(
//             label: "Payment",
//             value: _paymentMethod,
//             onTap: () => _showSelectionSheet(
//               "Payment Method", 
//               ["Credit Card", "PayPal", "Apple Pay", "Cash on Delivery"], 
//               (val) => setState(() => _paymentMethod = val)
//             ),
//           ),

//           _buildCheckoutTile(
//             label: "Promo Code",
//             value: "Pick Discount",
//             onTap: () { /* Handle promo logic */ },
//           ),

//           _buildCheckoutTile(
//             label: "Total Cost",
//             value: "\$13.99",
//             showArrow: false, // No selection for total cost
//             onTap: () {},
//           ),

//           const Spacer(),

//           // Checkout Button
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: SizedBox(
//               width: double.infinity,
//               height: 60,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
//                 ),
//                 onPressed: () {},
//                 child: const Text("Place Order", style: TextStyle(color: Colors.white, fontSize: 18)),
//               ),
//             ),
//           ),
//           SizedBox(height: 50,)
//         ],
//       ),
//     );
//   }

//   // Reusable widget for each checkout row
//   Widget _buildCheckoutTile({
//     required String label, 
//     required String value, 
//     required VoidCallback onTap,
//     bool showArrow = true,
//   }) {
//     return Column(
//       children: [
//         InkWell(
//           onTap: onTap,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//             child: Row(
//               children: [
//                 Text(
//                   label,
//                   style: const TextStyle(color: Colors.black54, fontSize: 16),
//                 ),
//                 const Spacer(), // Pushes the next widgets to the right
//                 Text(
//                   value,
//                   style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                 ),
//                 const SizedBox(width: 10),
//                 Icon(
//                   showArrow ? Icons.keyboard_arrow_down : Icons.info_outline, 
//                   size: 20, 
//                   color: Colors.black87
//                 ),
//               ],
//             ),
//           ),
//         ),
//         const Divider(height: 1, indent: 20, endIndent: 20),
//       ],
//     );
//   }
// }
