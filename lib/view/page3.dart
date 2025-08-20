import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/controller/provider/page3_provider.dart';
import 'package:weather_app/view/page2.dart';


class Page3 extends StatefulWidget {
  const Page3({super.key});

  @override
  State<Page3> createState() => _Page3State();
}

class _Page3State extends State<Page3> {
  @override
  void initState() {
   context.read<Page3Provider>().getweather();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.of(context).size;
    return Scaffold(
      // body: SafeArea(
      //   child: Column(
      //     children: [
      //       Padding(
      //         padding:  EdgeInsets.only(
      //           top: size.height*0.05,

      //         ),
      //         child: Row(
      //           children: [
      //             CircleAvatar(
      //               backgroundColor: Color(0xFF6251C3),
      //               child: Icon(Icons.arrow_back,color: Colors.white,),
      //             )
      //           ],
      //         ),
      //       )
      //     ],
      //   ),
      // ),
      body: Container(
      
       decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage("assets/welcome.png",),fit: BoxFit.cover,colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.3),BlendMode.darken)),
        // color: Color(0xFF6251C3) ,
        // gradient: LinearGradient(colors: [
        // Color(0xFF6251C3) ,
        //    Color.fromARGB(255, 207, 114, 215),


        // ]
        // )

       ),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding:EdgeInsets.only(
                top: size.height*0.02,
                left:  size.width*0.03,
                right: size.width*0.05,
              ),
              child: Row(
              
                children: [
                   CircleAvatar(
                      backgroundColor: Colors.white,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Page2()));
                        },
                        child: Icon(Icons.arrow_back,color: Color(0xFF6251C3),)),
                    ),
                    SizedBox(
                      width: size.width*0.70,
                    ),
                     CircleAvatar(
                      backgroundColor: Colors.white,
                      child: InkWell(
                        onTap: (){
                         var p= context.read<Page3Provider>();
                         showDialog(context: context, builder: (BuildContext context){
                          return AlertDialog(
                            backgroundColor: Colors.white,
                          title: Center(child: Text("Enter your City",style: TextStyle(color: Colors.purple,fontSize: 20,fontWeight: FontWeight.bold),)),
                          content: TextField(
                            controller: p.mycontroller,
                            
                            decoration: InputDecoration(
                              hintText: "City name",
                            ),
                          ),
                          actions: [
                            InkWell(
                              onTap: (){
                              
                                p.getweather();
                              Navigator.pop(context);
                                
                              },
                              child: Icon(Icons.add,color: Colors.purple,))
                          ],
                          );
                         });
                        //  p.getweather();
                          
                        },
                        child: Icon(Icons.add,color: Color(0xFF6251C3),)),
                    )
                ],
              ),
            ),
            Builder(
              builder: (context) {
                var p=  context.watch<Page3Provider>();
                return p.weatherdata==null? CircularProgressIndicator(): Column(
                 
                  children: [
                   Container(
                    child: 
                      Center(child: 
                        Text(p.weatherdata["name"].toString(),style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 30),),
                        
                      ),
                  ),
                 Image.asset(p.checkicon(p.weatherdata["weather"][0]["main"]),height: 200,width: 200,),
                
                 
                   Text("${(p.weatherdata["main"]["temp"]-273.15).round()}°C",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 70),),
                   Text(p.weatherdata["weather"][0]["main"],style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 20),),
                
                 Text(p.weatherdata["weather"][0]["description"],style: TextStyle(color: Colors.grey[300],fontSize: 15),),
                 Container(
                  child: Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Max : ${(p.weatherdata["main"]["temp_max"]-273.15).round()}°",style: TextStyle(color: Colors.white,fontSize: 20),),
                      Text("  Min : ${(p.weatherdata["main"]["temp_max"]-273.15).round()}°",style: TextStyle(color: Colors.white,fontSize: 20),),
                    ],
                  ),
                 ),
                 Container(
                   child: Image.asset(p.bottom,height: 150,width: 150,),
                                  
                 )
                ],);
              }
            ),
             
          ],
        ),
        
            // Color(0xFF6251C3),
          //  Color.fromARGB(255, 207, 114, 215),
          
          
         
      ),

    );
  }
}