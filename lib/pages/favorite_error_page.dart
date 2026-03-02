import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class FavoriteErrorPage extends StatefulWidget {
  const FavoriteErrorPage({super.key});

  @override
  State<FavoriteErrorPage> createState() => _FavoriteErrorPageState();
}

class _FavoriteErrorPageState extends State<FavoriteErrorPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.close),
          ),
          Center(child: Image.asset("assets/images/bag.png")),
          SizedBox(height: 20),
          Center(
            child: Text(
              "Oops! Order Failed",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
            ),
          ),
          Center(
            child: Text(
              "Something went tembley wrong",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ),
          SizedBox(height: 40),
          InkWell(
            onTap: () {},
            child: Container(
              height: 60,
              width: 280,
              decoration: BoxDecoration(
                color: Color(0xFF53B175),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Please Try Again",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: TextButton(
              onPressed: () {
                //  Navigator.push(context, MaterialPageRoute(builder: (builder)=>HomeScreen()));
              },
              child: Text(
                "Back to Home",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 17,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
