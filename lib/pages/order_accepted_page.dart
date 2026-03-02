import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_restaurent_app/switch/cart.dart';

class OrderAcceptedPage extends StatefulWidget {
  const OrderAcceptedPage({super.key});

  @override
  State<OrderAcceptedPage> createState() => _OrderAcceptedPageState();
}

class _OrderAcceptedPageState extends State<OrderAcceptedPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
         //   Container(child: Image(image: AssetImage("assets/images/bluer.png",),fit: BoxFit.cover,height: 400,)),
            Padding(
              padding: const EdgeInsets.only(top: 100, left: 20, right: 20),
              child: Image.asset("assets/images/tick.png"),
            ),
            SizedBox(height: 40,),
            Text("Your Order has been",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600),),
            Center(child: Text("accepted",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600),)),
            SizedBox(height: 10,),
            Text("Your items has been placed and is on",style: TextStyle(color: Colors.black87,fontSize: 16),),
            Text("it's way to beign processed",style: TextStyle(fontSize: 16),),
            SizedBox(height: 150,),
             InkWell(
            onTap: () {},
            child: Container(
              height: 60,
              width: 350,
              decoration: BoxDecoration(
                color: Color(0xFF53B175),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Track Order",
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
                 Navigator.push(context, MaterialPageRoute(builder: (builder)=>Cart()));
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
          )
          ],
        ),
      ),
    );
  }
}
