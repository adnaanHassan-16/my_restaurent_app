
import 'package:flutter/material.dart';

class MangoDetaile extends StatefulWidget {
  const MangoDetaile({super.key});

  @override
  State<MangoDetaile> createState() => _MangoDetaileState();
}

class _MangoDetaileState extends State<MangoDetaile> {
  int count = 1;
  double pricePerItem = 0.99;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            height: 315,
            decoration: BoxDecoration(
              color: const Color(0xFFF2F3F2),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              image: const DecorationImage(
                image: AssetImage("assets/images/mango1.png"),
                scale: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 210, left: 10),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_ios_new),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 210, right: 10),
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.ios_share),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 5),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Sweet Mango",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                Icon(Icons.favorite_border),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(left: 20, top: 5),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("7pcs,price"),
            ),
          ),

          const SizedBox(height: 20),

          /// 🔽 COUNTER ROW
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (count > 1) {
                      setState(() {
                        count--;
                      });
                    }
                  },
                  icon: const Icon(Icons.remove),
                ),

                Container(
                  height: 40,
                  width: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1, color: Colors.grey),
                  ),
                  child: Text(
                    count.toString(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      count++;
                    });
                  },
                  icon: const Icon(Icons.add, color: Color(0xFF53B175)),
                ),

                const Spacer(), // 🔥 ka fiican SizedBox 165

                Text(
                  "\$${(count * pricePerItem).toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 20),
            child: Divider(color: Colors.grey[200], thickness: 1),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Product Detaile",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                Icon(Icons.expand_more),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Text(
              "Mango is a sweet fruit that comes from the mango tree. It is known for its delicious taste and pleasant aroma. Mango is one of the most popular fruits in the world, ",

            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 20),
            child: Divider(color: Colors.grey[200], thickness: 1),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Nutritions",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 150),
                  child: Container(
                    height: 22,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.grey[200],
                    ),
                    child: Center(
                      child: const Text(
                        "50gr",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_outlined),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 20),
            child: Divider(color: Colors.grey[200], thickness: 1),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Review",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                SizedBox(width: 100),
                Row(
                  children: List.generate(
                    5,
                    (index) =>
                        const Icon(Icons.star, color: Colors.orange, size: 20),
                  ),
                ),

                const Icon(Icons.arrow_forward_ios_outlined),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: InkWell(
              onTap: () {},
              child: Container(
                height: 65,
                width: 400,
                decoration: BoxDecoration(
                  color: Color(0xFF53B175),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "Add To Basket",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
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