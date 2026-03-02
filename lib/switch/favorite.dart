import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:my_restaurent_app/pages/favorite_error_page.dart';

class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  final List<Map<String, dynamic>> favoriteItem = [
    {
      "name": "Organic Mango",
      "unit": "2pcs",
      "price": 5.99,
      "image": "mango.png",
    },
    {"name": "Red Apple", "unit": "6pcs", "price": 4.99, "image": "apple.png"},
    {
      "name": "Organic Bananna",
      "unit": "13pcs",
      "price": 4.99,
      "image": "bananna1.png",
    },
    {"name": "Pappaya ", "unit": "9pcs", "price": 2.99, "image": "papaya.png"},
    {"name": "Grapes", "unit": "7pcs", "price": 9.99, "image": "grapes.png"},
    {"name": "Cabbage", "unit": "8pcs", "price": 8.99, "image": "cabbage.png"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Text(
                "Favorite",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 10),
            Divider(),
            Expanded(
              child: ListView.separated(
                itemCount: favoriteItem.length,
                separatorBuilder: (context, index) =>
                    const Divider(indent: 20, endIndent: 20),
                itemBuilder: (context, index) {
                  return FavoriteItem(
                    name: favoriteItem[index]['name'],
                    unit: favoriteItem[index]['unit'],
                    price: favoriteItem[index]['price'],
                    image: "assets/images/${favoriteItem[index]['image']}",
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                       
                        child: Container(
                         height: 550,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
                         child: const FavoriteErrorPage(),
                        ),
                      );
                    },
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF53B175),
                  minimumSize: Size(double.infinity, 65),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  "Add All To Cart",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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

class FavoriteItem extends StatefulWidget {
  final String name;
  final String unit;
  final double price;
  final String image;

  const FavoriteItem({
    super.key,
    required this.name,
    required this.unit,
    required this.price,
    required this.image,
  });

  @override
  State<FavoriteItem> createState() => FavoriteItemState();
}

class FavoriteItemState extends State<FavoriteItem> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: SizedBox(
            height: 80,
            width: 80,
            child: Image.asset(
              widget.image,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.eco, color: Colors.green, size: 40),
            ),
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 70),
                    Text(
                      "\$${widget.price}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios_outlined),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(widget.unit, style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
