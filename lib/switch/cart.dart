import 'package:flutter/material.dart';
import 'package:my_restaurent_app/pages/checkout_page.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  // A simple list to keep track of our products
  final List<Map<String, dynamic>> cartItems = [
    {
      "name": "Organic Mango",
      "unit": "2pcs",
      "price": 3.50,
      "img": "mango.png",
    },
    {
      "name": "Bell Pepper Red",
      "unit": "1kg",
      "price": 4.99,
      "img": "pepper1.png",
    },
    {
      "name": "Organic Bananas",
      "unit": "7pcs",
      "price": 4.99,
      "img": "bananna1.png",
    },
    {"name": "Red Apple", "unit": "1kg", "price": 2.99, "img": "apple.png"},
    {"name": "Fresh Onion", "unit": "1kg", "price": 1.50, "img": "onion.png"},
    {"name": "Sweet Papaya", "unit": "1pc", "price": 5.99, "img": "papaya.png"},
    {"name": "Grapes", "unit": "500g", "price": 3.99, "img": "grapes.png"},
    {"name": "Carrot", "unit": "1kg", "price": 2.20, "img": "carrot1.png"},
    {"name": "Cabbage", "unit": "1pc", "price": 1.80, "img": "cabbage.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: const Text(
                "My Cart",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            const Divider(),

            /// SCROLLABLE LIST OF 9 ITEMS
            Expanded(
              child: ListView.separated(
                itemCount: cartItems.length,
                separatorBuilder: (context, index) =>
                    const Divider(indent: 20, endIndent: 20),
                itemBuilder: (context, index) {
                  return CartItemTile(
                    name: cartItems[index]['name'],
                    unit: cartItems[index]['unit'],
                    price: cartItems[index]['price'],
                    image: "assets/images/${cartItems[index]['img']}",
                  );
                },
              ),
            ),

            /// CHECKOUT BUTTON
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    backgroundColor: Colors.white,
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(25),
                      ),
                    ),
                    builder: (context) {
                      return const CheckoutPage();
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF53B175),
                  minimumSize: const Size(double.infinity, 65),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Go Checkout",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// --- REUSABLE COMPONENT FOR EACH FRUIT/VEGGIE ---
class CartItemTile extends StatefulWidget {
  final String name;
  final String unit;
  final double price;
  final String image;

  const CartItemTile({
    super.key,
    required this.name,
    required this.unit,
    required this.price,
    required this.image,
  });

  @override
  State<CartItemTile> createState() => _CartItemTileState();
}

class _CartItemTileState extends State<CartItemTile> {
  int itemQuantity = 1;

  @override
  Widget build(BuildContext context) {
    double totalPrice = widget.price * itemQuantity;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: [
          // Image
          SizedBox(
            width: 70,
            height: 70,
            child: Image.asset(
              widget.image,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.eco, color: Colors.green, size: 40),
            ),
          ),
          const SizedBox(width: 15),
          // Info & Price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Icon(Icons.close, color: Colors.grey, size: 20),
                  ],
                ),
                Text(
                  "${widget.unit}, Price",
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _qtyBtn(Icons.remove, () {
                      if (itemQuantity > 1) setState(() => itemQuantity--);
                    }),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        "$itemQuantity",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _qtyBtn(
                      Icons.add,
                      () => setState(() => itemQuantity++),
                      color: const Color(0xFF53B175),
                    ),
                    const Spacer(),
                    Text(
                      "\$${totalPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap, {Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Icon(icon, color: color ?? Colors.black, size: 20),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class Cart extends StatefulWidget {
//   const Cart({super.key});

//   @override
//   State<Cart> createState() => _CartState();
// }

// class _CartState extends State<Cart> {
//   int quantity = 1;

//   @override
//   Widget build(BuildContext context) {
//     double price = 4.99;
//     double totalPrice = price * quantity;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             SizedBox(height: 15),
//             Center(
//               child: Padding(
//                 padding: const EdgeInsets.only(top: 20),
//                 child: Text(
//                   "My Cart",
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             Divider(),

//             /// CART ITEM
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// IMAGE
//                   Image.asset("assets/images/pepper1.png", scale: 4),

//                   SizedBox(width: 15),

//                   /// TEXT + BUTTONS
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         /// TITLE + SUBTITLE + CANCEL ICON
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             /// Column-ka title + subtitle
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Bell Pepper Red",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   Text(
//                                     "1kg, price",
//                                     style: TextStyle(color: Colors.grey),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             /// Cancel icon
//                             IconButton(
//                               onPressed: () {},
//                               icon: Icon(Icons.cancel_outlined),
//                             ),
//                           ],
//                         ),

//                         SizedBox(height: 10),

//                         /// QUANTITY + PRICE
//                         Row(
//                           children: [
//                             /// MINUS
//                             GestureDetector(
//                               onTap: () {
//                                 if (quantity > 1) {
//                                   setState(() {
//                                     quantity--;
//                                   });
//                                 }
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.remove),
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// QUANTITY NUMBER
//                             Text(
//                               quantity.toString(),
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// ADD
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   quantity++;
//                                 });
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.add, color: Colors.green),
//                               ),
//                             ),

//                             /// PUSH PRICE TO FAR RIGHT
//                             Spacer(),

//                             /// TOTAL PRICE
//                             Text(
//                               "\$${totalPrice.toStringAsFixed(2)}",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20),
//               child: Divider(thickness: 1),
//             ),

//             /// CART ITEM
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// IMAGE
//                   Image.asset("assets/images/pepper1.png", scale: 4),

//                   SizedBox(width: 15),

//                   /// TEXT + BUTTONS
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         /// TITLE + SUBTITLE + CANCEL ICON
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             /// Column-ka title + subtitle
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Bell Pepper Red",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   Text(
//                                     "1kg, price",
//                                     style: TextStyle(color: Colors.grey),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             /// Cancel icon
//                             IconButton(
//                               onPressed: () {},
//                               icon: Icon(Icons.cancel_outlined),
//                             ),
//                           ],
//                         ),

//                         SizedBox(height: 10),

//                         /// QUANTITY + PRICE
//                         Row(
//                           children: [
//                             /// MINUS
//                             GestureDetector(
//                               onTap: () {
//                                 if (quantity > 1) {
//                                   setState(() {
//                                     quantity--;
//                                   });
//                                 }
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.remove),
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// QUANTITY NUMBER
//                             Text(
//                               quantity.toString(),
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// ADD
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   quantity++;
//                                 });
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.add, color: Colors.green),
//                               ),
//                             ),

//                             /// PUSH PRICE TO FAR RIGHT
//                             Spacer(),

//                             /// TOTAL PRICE
//                             Text(
//                               "\$${totalPrice.toStringAsFixed(2)}",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20),
//               child: Divider(thickness: 1),
//             ),

//             /// CART ITEM
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// IMAGE
//                   Image.asset("assets/images/pepper1.png", scale: 4),

//                   SizedBox(width: 15),

//                   /// TEXT + BUTTONS
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         /// TITLE + SUBTITLE + CANCEL ICON
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             /// Column-ka title + subtitle
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Bell Pepper Red",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   Text(
//                                     "1kg, price",
//                                     style: TextStyle(color: Colors.grey),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             /// Cancel icon
//                             IconButton(
//                               onPressed: () {},
//                               icon: Icon(Icons.cancel_outlined),
//                             ),
//                           ],
//                         ),

//                         SizedBox(height: 10),

//                         /// QUANTITY + PRICE
//                         Row(
//                           children: [
//                             /// MINUS
//                             GestureDetector(
//                               onTap: () {
//                                 if (quantity > 1) {
//                                   setState(() {
//                                     quantity--;
//                                   });
//                                 }
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.remove),
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// QUANTITY NUMBER
//                             Text(
//                               quantity.toString(),
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// ADD
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   quantity++;
//                                 });
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.add, color: Colors.green),
//                               ),
//                             ),

//                             /// PUSH PRICE TO FAR RIGHT
//                             Spacer(),

//                             /// TOTAL PRICE
//                             Text(
//                               "\$${totalPrice.toStringAsFixed(2)}",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.only(left: 20, right: 20),
//               child: Divider(thickness: 1),
//             ),

//             /// CART ITEM
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// IMAGE
//                   Image.asset("assets/images/pepper1.png", scale: 4),

//                   SizedBox(width: 15),

//                   /// TEXT + BUTTONS
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         /// TITLE + SUBTITLE + CANCEL ICON
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             /// Column-ka title + subtitle
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Bell Pepper Red",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   Text(
//                                     "1kg, price",
//                                     style: TextStyle(color: Colors.grey),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             /// Cancel icon
//                             IconButton(
//                               onPressed: () {},
//                               icon: Icon(Icons.cancel_outlined),
//                             ),
//                           ],
//                         ),

//                         SizedBox(height: 10),

//                         /// QUANTITY + PRICE
//                         Row(
//                           children: [
//                             /// MINUS
//                             GestureDetector(
//                               onTap: () {
//                                 if (quantity > 1) {
//                                   setState(() {
//                                     quantity--;
//                                   });
//                                 }
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.remove),
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// QUANTITY NUMBER
//                             Text(
//                               quantity.toString(),
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),

//                             SizedBox(width: 10),

//                             /// ADD
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   quantity++;
//                                 });
//                               },
//                               child: Container(
//                                 height: 35,
//                                 width: 35,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(Icons.add, color: Colors.green),
//                               ),
//                             ),

//                             /// PUSH PRICE TO FAR RIGHT
//                             Spacer(),

//                             /// TOTAL PRICE
//                             Text(
//                               "\$${totalPrice.toStringAsFixed(2)}",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Divider(),
//             SizedBox(height: 20),
//             Center(
//               child: InkWell(
//                 onTap: () {},
//                 child: Container(
//                   height: 65,
//                   width: 350,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20),
//                     color: Color(0xFF53B175),
//                   ),
//                   child: Center(
//                     child: Text(
//                       "Go Checkout",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
