
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:services_provider_app/view/log in.dart';



class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds:10),(){
    Navigator.pushReplacement(context,
     MaterialPageRoute(builder: (context) => Signin(),
     ));
    });
  }
  @override
  Widget build(BuildContext context) {
   return Scaffold(
body: Container(
  color: Color.fromARGB(255, 240, 232, 223),
  child:Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [ 
        Image.asset('assets/images/logo.png' ,height:200 ,),
      Center(child: Text ('Quickfix Services', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold,color: Color(0xFF2C2C2C)
      ),
      ),
      
      
      ),
      SizedBox(height: 20,),
      Text('Fast. Reliable. Right at Your Doorstep!',style: TextStyle(fontSize: 15),
      ),
        SizedBox(height: 30),
        CircularProgressIndicator(
          color: Color(0xFFE6A538),
        ),
    ],
  ),

 ),
 
   );
  }
}