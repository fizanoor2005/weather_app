
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/controller/provider/page2_provider.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  Widget build(BuildContext context) {
    var size= MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/welcome.png"),fit: BoxFit.cover),
        ),
        child: Stack(
          children: [
            Positioned(
              top: size.height*0.52,
              child: Padding(
                padding:EdgeInsets.only(
                  left:size.width*0.05,
                   right:size.width*0.05,
                   bottom: size.width*0.05,

                ),
                child: Container(
                  height:size.height*0.45 ,
                  width: size.width*0.90,
                 
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20)
                    ),
                     color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top:size.height*0.03),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                        // SizedBox(width:size.width*0.05),
                        InkWell(
                          onTap: (){
                                 var p=context.read<Page2Provider>();
                                 p.addtext1();
                                
                          },
                          child: Builder(
                            builder: (context) {
                               var p=context.watch<Page2Provider>();
                              return Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                 shape: BoxShape.circle,
                                 color:p.circle1==true?Color(0xFF6251C3): Colors.grey[200],
                               
                                 
                                ),
                               
                                
                              );
                            }
                          ),
                        ),
                        SizedBox(width:size.width*0.04),
                        InkWell(
                          onTap: (){
                             var p=context.read<Page2Provider>();
                                 p.addtext2();
                          },
                          child: Builder(
                            builder: (context) {
                               var p=context.watch<Page2Provider>();
                              return Container(
                               height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                 shape: BoxShape.circle,
                                 color:p.circle2==true?Color(0xFF6251C3):Colors.grey[200],
                                 
                                ),
                              );
                            }
                          ),
                        ),
                        SizedBox(width:size.width*0.04),
                        
                        InkWell(
                          onTap: () {
                             var p=context.read<Page2Provider>();
                                 p.addtext3();
                          },
                          child: Builder(
                            builder: (context) {
                              var p= context.watch<Page2Provider>();
                              return Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                 shape: BoxShape.circle,
                                  color:p.circle3==true?Color(0xFF6251C3):Colors.grey[200],
                                 
                                ),
                              );
                            }
                          ),
                        ),
                        
                                            ],
                                          ),
                      ),
                  Padding(
                    padding:EdgeInsets.only(top: size.height*0.03,
                    left:size.width*0.03,right: size.width*0.03 ,bottom: size.height*0.02),
                    child: Row(
                      children: [
                        Container(child: Builder(
                          builder: (context) {
                            var p=context.watch<Page2Provider>();
                            return Expanded(child: Text(p.text1.toString(),textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),));
                          }
                        ),),
                      ],
                    ),
                  ),
                   Padding(
                     padding: EdgeInsets.only(
                    left:size.width*0.05,right: size.width*0.05 ,bottom: size.height*0.04),
                     child: Container(child: Builder(
                          builder: (context) {
                            var p=context.watch<Page2Provider>();
                            return Text(p.text2.toString(),textAlign: TextAlign.center,style: TextStyle(color: Colors.grey[600]),);
                          }
                        ),),
                   ),
                   InkWell(
                    onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Page3()));

                    },
                     child: Container(
                      height: size.height*0.090,
                      width:  size.width*0.70  ,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Color(0xFF6251C3),
                      ),
                      child: Center(child: Text("Get Started",style: TextStyle(color: Colors.white),)),
                     ),
                   )
                    ],
                    
                  )
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}