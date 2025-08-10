import "package:curved_navigation_bar/curved_navigation_bar.dart";
import "package:flutter/material.dart";
import "package:services_provider_app/view/chat%20screen.dart";
import "package:services_provider_app/view/home.dart";
import "package:services_provider_app/view/order.dart";
import "package:services_provider_app/view/profile.dart";

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});
 @override
  State<Bottomnav> createState() =>bottomnavState();
}
class bottomnavState extends State<Bottomnav> {


  late List<Widget>screens;

  //late SplashScreen splashScreen;
  late Home homescreen;                           //we have called all this pages in bottomnav
  late Order order;
  late Chatscreen chatscreen;
  late Profile profilescreen;

  int currentTabIndex=0;           //count



  @override
  void initState() {

    homescreen=Home();
    order=Order();
    super.initState();
    chatscreen=Chatscreen();
    profilescreen=Profile();
    screens=[homescreen  ,order,chatscreen,profilescreen];
  }
  @override
  Widget build(BuildContext context) {
    
return Scaffold(
  bottomNavigationBar: CurvedNavigationBar(
    height: 70,
    backgroundColor: Colors.white,
    color: Colors.black,
    animationDuration: Duration(milliseconds: 500),
    onTap: (int index) {
      setState(() {
        currentTabIndex=index;
      });
      
    },
    items:[
      Icon(Icons.home_outlined,color: Colors.white,size: 30.0,),
      Icon(Icons.shop_2_outlined,color: Colors.white,size: 30.0,),
      Icon(Icons.chat_outlined,color: Colors.white,size: 30.0,),
      Icon(Icons.person,color: Colors.white,size: 30.0,),
      ] ),
      body: screens[currentTabIndex],
);
  }
}