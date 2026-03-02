import 'package:flutter/material.dart';
import 'package:my_restaurent_app/components/bakrey_snackes.dart';
import 'package:my_restaurent_app/components/beverages.dart';
import 'package:my_restaurent_app/components/cooking_oile.dart';
import 'package:my_restaurent_app/components/dairy_eggs.dart';
import 'package:my_restaurent_app/components/meat_fish.dart';
import 'package:my_restaurent_app/components/vegitable.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  final TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> categories = [
    {
      "name": "Fresh Fruits & Vegetable",
      "image": "assets/images/vegitables.png",
      "page": Vegitable(),
      "color": Color(0xFF53B175)
    },
    {
      "name": "Cooking Oil & Ghee",
      "image": "assets/images/oile.png",
      "page": CookingOile(),
      "color": Color(0xFFF8A44C)
    },
    {
      "name": "Meat & Fish",
      "image": "assets/images/cooking meat.png",
      "page": MeatFish(),
      "color": Color(0xFFF7A593)
    },
    {
      "name": "Bakery & Snacks",
      "image": "assets/images/bakrey.png",
      "page": BakreySnackes(),
      "color": Color(0xFFD3B0E0)
    },
    {
      "name": "Dairy & Eggs",
      "image": "assets/images/eggs.png",
      "page": DairyEggs(),
      "color": Color(0xFFFDE598)
    },
    {
      "name": "Beverages",
      "image": "assets/images/revereges.png",
      "page": Beverages(),
      "color": Color(0xFFB7DFF5)
    },
    {
      "name": "Cooking Oil & Ghee",
      "image": "assets/images/oile.png",
      "page": CookingOile(),
      "color": Color(0xFFF8A44C)
    },
    {
      "name": "Meat & Fish",
      "image": "assets/images/cooking meat.png",
      "page": MeatFish(),
      "color": Color(0xFFF7A593)
    },
  ];

  List<Map<String, dynamic>> filteredList = [];

  @override
  void initState() {
    super.initState();
    filteredList = categories;
  }

  void filterSearch(String value) {
    setState(() {
      filteredList = categories
          .where((item) =>
              item["name"].toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Find Products",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),

              // 🔍 Search Field
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: filterSearch,
                  decoration: const InputDecoration(
                    hintText: "Search Store",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ✅ GridView
              Expanded(
                child: GridView.builder(
                  itemCount: filteredList.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    final item = filteredList[index];

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => item["page"]),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: item["color"].withOpacity(0.15),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: item["color"]),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(item["image"], height: 80),
                            const SizedBox(height: 20),
                            Text(
                              item["name"],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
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
// import 'package:my_restaurent_app/components/bakrey_snackes.dart';
// import 'package:my_restaurent_app/components/beverages.dart';
// import 'package:my_restaurent_app/components/cooking_oile.dart';
// import 'package:my_restaurent_app/components/dairy_eggs.dart';
// import 'package:my_restaurent_app/components/meat_fish.dart';
// import 'package:my_restaurent_app/components/vegitable.dart';

// class Explore extends StatelessWidget {
//   const Explore({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFFCFCFC),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 30),
//                   child: Text(
//                     "Find Products",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 10),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20, right: 20),
//                 child: Container(
//                   height: 50,
//                   width: 400,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   child: Row(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(left: 10),
//                         child: Icon(Icons.search, size: 30),
//                       ),
//                       SizedBox(width: 5),
//                       Expanded(
//                         child: TextField(
//                           decoration: InputDecoration(
//                             hintText: "Searche Store",
//                             border: InputBorder.none,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // fresh friut vegitable
//               SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Row(
//                   children: [
//                     InkWell(
//                       onDoubleTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (_)=>Vegitable()));
//                       },
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 236, 252, 241),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFF53B175),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 15, left: 15),
//                               child: Image.asset(
//                                 "assets/images/vegitables.png",
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Text(
//                               "Fresh Fruits\n& Vegitable",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     // cooking oile

//                     SizedBox(width: 10),
//                     InkWell(
//                       onDoubleTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (_)=>CookingOile()));
//                       },
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 253, 242, 229),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFFF8A44C),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 top: 15,
//                                 left: 10,
//                                 right: 10,
//                               ),
//                               child: Image.asset("assets/images/oile.png"),
//                             ),
//                             SizedBox(height: 20),
//                             Text(
//                               "Cooking Oile\n& Ghee",
//                               style: TextStyle(
//                                 fontSize: 15,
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

//               // meat and fish

//               SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Row(
//                   children: [
//                     InkWell(
//                       onDoubleTap: () {
//                          Navigator.push(context, MaterialPageRoute(builder: (_)=>MeatFish()));
//                       },
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 252, 236, 233),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFFF7A593),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 top: 30,
//                                 left: 10,
//                                 right: 10,
//                               ),
//                               child: Image.asset(
//                                 "assets/images/cooking meat.png",
//                                 scale: 0.9,
//                               ),
//                             ),
//                             SizedBox(height: 30),
//                             Text(
//                               "Meat & Fish",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     // backrey and snakes

//                     SizedBox(width: 10),
//                     InkWell(
//                       onDoubleTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (_)=>BakreySnackes()));
//                       },
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 239, 233, 241),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFFD3B0E0),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 top: 20,
//                                 left: 10,
//                                 right: 10,
//                               ),
//                               child: Image.asset(
//                                 "assets/images/bakrey.png",
//                                 scale: 0.9,
//                               ),
//                             ),
//                             SizedBox(height: 40),
//                             Text(
//                               "Bakrey& Snackes",
//                               style: TextStyle(
//                                 fontSize: 15,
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

//               // eggs

//               SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Row(
//                   children: [
//                     InkWell(
//                        onDoubleTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (_)=>DairyEggs()));
//                       },
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 252, 242, 215),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFFFDE598),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 top: 20,
//                                 left: 10,
//                                 right: 10,
//                               ),
//                               child: Image.asset(
//                                 "assets/images/eggs.png",
//                                 scale: 0.9,
//                               ),
//                             ),
//                             SizedBox(height: 40),
//                             Text(
//                               "Dairy& Eggs",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     //  reverges

//                     SizedBox(width: 10),
//                     InkWell(
//                       onDoubleTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (_)=>Beverages()));
//                       },
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 223, 242, 252),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFFB7DFF5),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 top: 20,
//                                 left: 10,
//                                 right: 10,
//                               ),
//                               child: Image.asset(
//                                 "assets/images/revereges.png",
//                                 scale: 0.9,
//                               ),
//                             ),
//                             SizedBox(height: 40),
//                             Text(
//                               "Beverages",
//                               style: TextStyle(
//                                 fontSize: 15,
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
//               Padding(
//                 padding: const EdgeInsets.only(left: 20),
//                 child: Row(
//                   children: [
//                     InkWell(
//                       onDoubleTap: () {},
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 232, 228, 250),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFF836AF6),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 15, left: 15),
//                               child: Image.asset(
//                                 "assets/images/vegitables.png",
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Text(
//                               "Fresh Fruits\n& Vegitable",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     InkWell(
//                       onDoubleTap: () {},
//                       child: Container(
//                         height: 200,
//                         width: 170,
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 252, 227, 237),
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             width: 1,
//                             color: Color(0xFFD73B77),
//                           ),
//                         ),

//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 15, left: 15),
//                               child: Image.asset(
//                                 "assets/images/vegitables.png",
//                               ),
//                             ),
//                             SizedBox(height: 20),
//                             Text(
//                               "Fresh Fruits\n& Vegitable",
//                               style: TextStyle(
//                                 fontSize: 15,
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
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
