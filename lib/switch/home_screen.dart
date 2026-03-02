import 'package:flutter/material.dart';
import 'package:my_restaurent_app/detaile/apple_detaile.dart';
import 'package:my_restaurent_app/detaile/bananna_detaile.dart';
import 'package:my_restaurent_app/detaile/bellPepper_detaile.dart';
import 'package:my_restaurent_app/detaile/chicken_detaile.dart';
import 'package:my_restaurent_app/detaile/fish_detaile.dart';
import 'package:my_restaurent_app/detaile/ginger_detaile.dart';
import 'package:my_restaurent_app/detaile/goat_detaile.dart';
import 'package:my_restaurent_app/detaile/mango_detaile.dart';
import 'package:my_restaurent_app/detaile/onion_detaile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> products = [
    {
      "name": "Organic Bananas",
      "price": 4.99,
      "image": "assets/images/bananna.png",
      "category": "Exclusive",
      "page": BanannaDetaile(),
    },
    {
      "name": "Natural Apple",
      "price": 7.99,
      "image": "assets/images/apple.png",
      "category": "Exclusive",
      "page": AppleDetaile(),
    },
    {
      "name": "Sweet Mango",
      "price": 0.99,
      "image": "assets/images/mango.png",
      "category": "Exclusive",
      "page": MangoDetaile(),
    },
    {
      "name": "Bell Pepper Red",
      "price": 3.99,
      "image": "assets/images/pepper.png",
      "category": "Best",
      "page": BellpepperDetaile(),
    },
    {
      "name": "Ginger",
      "price": 1.99,
      "image": "assets/images/ginger.png",
      "category": "Best",
      "page": GingerDetaile(),
    },
    {
      "name": "Onion",
      "price": 1.49,
      "image": "assets/images/onion.png",
      "category": "Best",
      "page": OnionDetaile(),
    },
    {
      "name": "Brosto Chicken",
      "price": 9.99,
      "image": "assets/images/chicking.png",
      "category": "Meat",
      "page": ChickenDetaile(),
    },
    {
      "name": "Fish Meat",
      "price": 12.99,
      "image": "assets/images/fish.png",
      "category": "Meat",
      "page": FishDetaile(),
    },
    {
      "name": "Goat Meat",
      "price": 30.49,
      "image": "assets/images/meat.png",
      "category": "Meat",
      "page": GoatDetaile(),
    },
  ];

  List<Map<String, dynamic>> filteredList = [];

  @override
  void initState() {
    super.initState();
    filteredList = products;
  }

  void filterSearch(String value) {
    setState(() {
      filteredList = products
          .where((item) =>
              item["name"].toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {

    bool isSearching = searchController.text.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              const SizedBox(height: 20),
              Image.asset("assets/images/carrot.png", height: 35),

              const SizedBox(height: 10),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on),
                  Text(
                    "Dhaka,Banasrre",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // 🔍 SEARCH
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 10),
                      const Icon(Icons.search),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          onChanged: filterSearch,
                          decoration: const InputDecoration(
                            hintText: "Search products...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              if (!isSearching) ...[
                Image.asset("assets/images/banner.png"),
                const SizedBox(height: 15),
                _buildCategory(context, "Exclusive"),
                _buildCategory(context, "Best"),
                _buildCategory(context, "Meat"),
              ] else ...[
                const SizedBox(height: 20),

                if (filteredList.isEmpty)
                  const Center(
                    child: Text(
                      "No products found",
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      return _buildProductCard(
                          context, filteredList[index]);
                    },
                  ),
              ],

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategory(BuildContext context, String category) {
    final categoryProducts =
        products.where((p) => p["category"] == category).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
              const Text(
                "See all",
                style: TextStyle(color: Color(0xFF53B175)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 245,
          child: ListView.separated(
            
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemCount: categoryProducts.length,
            itemBuilder: (context, index) {
              return _buildProductCard(
                  context, categoryProducts[index]);
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildProductCard(BuildContext context, Map<String, dynamic> item) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Image.asset(item["image"], height: 80),
          const SizedBox(height: 10),
          Text(item["name"],
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          Text("\$${item["price"]}"),
          const Spacer(),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF53B175),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item["page"]),
              );
            },
            child: const Text("View"),
          ),
        ],
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:my_restaurent_app/detaile/apple_detaile.dart';
// import 'package:my_restaurent_app/detaile/bananna_detaile.dart';
// import 'package:my_restaurent_app/detaile/bellPepper_detaile.dart';
// import 'package:my_restaurent_app/detaile/chicken_detaile.dart';
// import 'package:my_restaurent_app/detaile/fish_detaile.dart';
// import 'package:my_restaurent_app/detaile/ginger_detaile.dart';
// import 'package:my_restaurent_app/detaile/goat_detaile.dart';
// import 'package:my_restaurent_app/detaile/mango_detaile.dart';
// import 'package:my_restaurent_app/detaile/onion_detaile.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFFCFCFC),

//       body: SafeArea(
//         child: SingleChildScrollView(
//           scrollDirection: Axis.vertical,
//           child: Column(
//             children: [
//               Center(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 20),
//                   child: Image.asset("assets/images/carrot.png", height: 35),
//                 ),
//               ),
//               SizedBox(height: 10),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.location_on),
//                   Text(
//                     "Dhaka,Banasrre",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 10),
//               Padding(
//                 padding: const EdgeInsets.only(left: 10, right: 10),

//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   height: 55,

//                   child: Row(
//                     crossAxisAlignment:
//                         CrossAxisAlignment.center, // ⭐ important
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(left: 10),
//                         child: const Icon(
//                           Icons.search,
//                           color: Colors.black,
//                           size: 24,
//                         ),
//                       ),
//                       const SizedBox(width: 8),

//                       Expanded(
//                         child: Stack(
//                           children: [
//                             TextField(
//                               decoration: const InputDecoration(
//                                 hintText: "Search",
//                                 border: InputBorder.none, // ✅ remove line
//                                 // prefixIcon: Icon(Icons.search),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(height: 15),
//               Image.asset("assets/images/banner.png"),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 10),
//                     child: Text(
//                       "Exclusive Offer",
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 10),
//                     child: Text(
//                       "See all",
//                       style: TextStyle(
//                         color: Color(0xFF53B175),
//                         fontWeight: FontWeight.w500,
//                         fontSize: 17,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 10),
//               SizedBox(
//                 height: 245,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 20),
//                       child: Container(
//                         // height: 200,
//                         width: 165,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Image.asset("assets/images/bananna.png"),
//                             SizedBox(height: 2),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Organic Banannas",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "7pcs,price",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$4.99",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => BanannaDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10),
//                       child: Container(
//                         // height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Center(
//                               child: Image.asset(
//                                 "assets/images/apple.png",
//                                 height: 115,
//                                 width: 100,
//                               ),
//                             ),
//                             SizedBox(height: 2),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Natural apple",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "1kg,price",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$7.99",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => AppleDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: Container(
//                         // height: 200,
//                         width: 165,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 15, left: 30),
//                               child: Image.asset(
//                                 "assets/images/mango.png",
//                                 height: 100,
//                               ),
//                             ),
//                             SizedBox(height: 2),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Sweet Mango",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "7pcs,price",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$0.99",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => MangoDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 10),
//                     child: Text(
//                       "Best Selling",
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 10),
//                     child: Text(
//                       "See all",
//                       style: TextStyle(
//                         color: Color(0xFF53B175),
//                         fontWeight: FontWeight.w500,
//                         fontSize: 17,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               SizedBox(height: 10),
//               SizedBox(
//                 height: 245,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 20),
//                       child: Container(
//                         // height: 200,
//                         width: 165,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10, top: 15),
//                               child: Image.asset(
//                                 "assets/images/pepper.png",
//                                 height: 90,
//                               ),
//                             ),
//                             SizedBox(height: 5),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Bell Peper Red",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "7pcs,price",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$3.99",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => BellpepperDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10),
//                       child: Container(
//                         // height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Center(
//                               child: Image.asset(
//                                 "assets/images/ginger.png",
//                                 height: 115,
//                                 width: 100,
//                               ),
//                             ),
//                             SizedBox(height: 2),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Ginger",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "1kg,price",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$1.99",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => GingerDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: Container(
//                         // height: 200,
//                         width: 165,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 20, left: 20),
//                               child: Image.asset(
//                                 "assets/images/onion.png",
//                                 height: 90,
//                               ),
//                             ),
//                             SizedBox(height: 2),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Onion ",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "7pcs,priceg",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$1.49",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => OnionDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 10),
//                     child: Text(
//                       "Groceries",
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 10),
//                     child: Text(
//                       "See all",
//                       style: TextStyle(
//                         color: Color(0xFF53B175),
//                         fontWeight: FontWeight.w500,
//                         fontSize: 17,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               SizedBox(height: 10),

//               SizedBox(
//                 height: 100,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 20),
//                       child: Container(
//                         height: 90,
//                         width: 230,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(16),
//                           color: Color.fromARGB(255, 246, 220, 192),
//                         ),
//                         child: Row(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Image.asset(
//                                 "assets/images/bulses.png",
//                                 height: 70,
//                               ),
//                             ),
//                             SizedBox(width: 15),
//                             Text(
//                               "Pulses",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 15),
//                     Padding(
//                       padding: const EdgeInsets.only(right: 20),
//                       child: Container(
//                         height: 90,
//                         width: 230,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(16),
//                           color: Color.fromARGB(255, 202, 239, 216),
//                         ),
//                         child: Row(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(left: 2),
//                               child: Image.asset(
//                                 "assets/images/rice.png",
//                                 height: 70,
//                               ),
//                             ),
//                             SizedBox(width: 10),
//                             Text(
//                               "Rice",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 6),
//                     Padding(
//                       padding: const EdgeInsets.only(right: 10),
//                       child: Container(
//                         height: 90,
//                         width: 230,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(16),
//                           color: Color.fromARGB(255, 217, 224, 241),
//                         ),
//                         child: Row(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(left: 3),
//                               child: Image.asset(
//                                 "assets/images/vegitable.png",
//                                 height: 80,
//                               ),
//                             ),
//                             SizedBox(width: 3),
//                             Text(
//                               "Vegitable",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               SizedBox(height: 20),
//               SizedBox(
//                 height: 245,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 20),
//                       child: Container(
//                         // height: 200,
//                         width: 165,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10, top: 15),
//                               child: Image.asset(
//                                 "assets/images/chicking.png",
//                                 height: 90,
//                               ),
//                             ),
//                             SizedBox(height: 5),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Brosto Chicken",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "7pcs,priceg",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$9.99",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => ChickenDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10),
//                       child: Container(
//                         // height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Center(
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 20),
//                                 child: Image.asset(
//                                   "assets/images/fish.png",
//                                   height: 90,
//                                   // width: 100,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: 2),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Fish Meat",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "1kg,price",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$12.99",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => FishDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 5),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: Container(
//                         // height: 200,
//                         width: 165,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: Colors.transparent,
//                           border: Border.all(
//                             width: 1,
//                             color: Colors.grey,
//                             // you can use gradient with custom paint
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 20, left: 20),
//                               child: Image.asset(
//                                 "assets/images/meat.png",
//                                 height: 90,
//                               ),
//                             ),
//                             SizedBox(height: 2),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "Goat Meat ",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w500,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 10),
//                               child: Text(
//                                 "7pcs,price",
//                                 style: TextStyle(color: Colors.black54),
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(left: 10),
//                                   child: Text(
//                                     "\$30.49",
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.only(right: 10),
//                                   child: Container(
//                                     height: 50,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       color: Color(0xFF53B175),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: IconButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) => GoatDetaile(),
//                                           ),
//                                         );
//                                       },
//                                       icon: Icon(
//                                         Icons.add,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               SizedBox(height: 50),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
