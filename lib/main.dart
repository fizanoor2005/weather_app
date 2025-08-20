import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/controller/provider/page2_provider.dart';
import 'package:weather_app/controller/provider/page3_provider.dart';
import 'package:weather_app/view/page1.dart';

import 'package:weather_app/view/page3.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>Page2Provider()),
        ChangeNotifierProvider(create: (context)=>Page3Provider())

      ],
      child: MaterialApp(
        home: Page1(),
        debugShowCheckedModeBanner: false,
      
      ),
    );
  }
}