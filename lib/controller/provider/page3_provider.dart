import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class Page3Provider extends ChangeNotifier{
var weatherdata;
TextEditingController mycontroller =TextEditingController(text: "lahore");

getweather([city="lahore"])async{
String city= mycontroller.text;

  var url=Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$city&appid=3c2e7a2bb91e06af1b7c5a61c42636de");
  var response= await http.get(url);
  
  // print(response.body);
  if(response.statusCode==200){
var fresponse=jsonDecode(response.body);
weatherdata=fresponse;
notifyListeners();
  }

}
String bottom="assets/sun.png";
checkicon(weather){
  if(weather==null){
    bottom="assets/sun.png";
    return "assets/app_icon.png";
    

  }
else if(weather=="Clouds"){
  bottom="assets/anicloud.png";
  return "assets/clouds.png";


}
else if(weather=="Smoke"){
  bottom="assets/anicloud.png";
  return "assets/smoke.png";

}
else if(weather=="Rain"){
  bottom="assets/anicloud.png";  
  return "assets/rain.png";

}
else if(weather=="Clear"){
  bottom="assets/anisun.png";
  return "assets/sun.png";

}

 return "assets/app_icon.png";

}



}