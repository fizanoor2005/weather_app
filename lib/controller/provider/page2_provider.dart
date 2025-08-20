import 'package:flutter/material.dart';

class Page2Provider extends ChangeNotifier{
  bool circle1 =true;
  bool circle2 =false;
  bool circle3 =false;
String text1="Explore global map of wind, weather and ocean conditions";
String text2="Planing your trip become more easier with ideal weather app.You can instantly see the whole world weather within few seconds.";

// String text2="helhhlo";
// String text3="helnnlo";

  

  addtext1(){
    circle1=true;
    circle2 =false;
    circle3 =false;
    text1;
    text2="Planing your trip become more easier with ideal weather app.You can instantly see the whole world weather within few seconds.";
    notifyListeners();

  }
  
  addtext2(){
    circle1=false;
    circle2 =true;
    circle3 =false;
    text1;
    text2="Get instant updates on your current location's temperature, humidity, wind speed, and visibility — all in one sleek view.";
    
    notifyListeners();

  }
  addtext3(){
    circle1=false;
    circle2 =false;
    circle3 =true;
    text1;
    text2="Watch storm paths, rain clouds, and wind activity in real-time with our interactive weather radar."; 
    notifyListeners();

  }

  
}