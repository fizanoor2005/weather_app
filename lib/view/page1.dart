import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weather_app/view/page2.dart';



class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
 @override
  void initState() {
   Timer(Duration(seconds: 2), (){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Page2()));
   });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CircleAvatar(
              backgroundColor: Color(0xFF6251C3),
              radius: 70,
              child: Center(child: Image.asset("assets/app_icon.png",height: 200,))),
          ),
          Container(
            child: Row
            (
              crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text("W",style:TextStyle(fontSize: 55,color:Color(0xFF6251C3),fontWeight: FontWeight.bold ),),
              Column(
                children: [
         
                  Text("eather",style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: 
                    Color.fromARGB(255, 207, 114, 215),
                  ),),
                  Text("Forcasts",style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color:
                    Color.fromARGB(255, 207, 114, 215),
                  
                  ),),
                ],
              )
            ],
            ),
          )
        ],
      ),


    );
  }
}