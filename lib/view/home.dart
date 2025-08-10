//import "dart:ui";

import "package:flutter/material.dart";
import "package:services_provider_app/view/book.dart";

class Home  extends StatefulWidget {
  const Home({super.key});
 @override
  State<Home> createState() =>HomeState();
}
class HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    
return Scaffold(
 backgroundColor:  Color(0xFFF9F1E8),
  
  body: SingleChildScrollView(
    child: Container(
      
      

     
    child: Column(
     crossAxisAlignment: CrossAxisAlignment.start,
    children: [
     Container(
    
    
             
    padding: EdgeInsets.only(top: 50.0, left: 20.0, right:20.0),
     width:MediaQuery.of(context).size.width,
    decoration: BoxDecoration( color:Color(0xFFF9F1E8)),        
          
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          
          children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              
                
              
           Text('hello,iffat',style: TextStyle(color: Color(0xFFC5871D) , fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
             ClipRRect(   
              borderRadius: BorderRadius.circular(60),
              child: Image.asset('assets/images/girl.jpg',height: 60, width: 60 ,fit: BoxFit.cover)),
      
            ],
          ),
          Text('which service do\n you need?',
          style: TextStyle(color:Color(0xFF2E2E2E) , fontSize: 23.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16.0,),
              
              SizedBox(height: 10,),
              Container(
              
                padding: EdgeInsets.only(left: 20.0),
                 width:MediaQuery.of(context).size.width,
                 decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                 child:TextField(
                  decoration: InputDecoration(border: InputBorder.none,hintText: 'how can i help you?',hintStyle: TextStyle(color:Color(0xFF727272)),suffixIcon:Icon(Icons.search,color:Color(0xFF212121)) ),
                 )
              ),
              SizedBox(height: 20.0,),
              Row(children: [
             

                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(color:  Color(0xFF1C1C1C), borderRadius: BorderRadius.circular(40)),
                      child:
                      Image.asset("assets/images/reparing.png", height: 40,width: 40,fit: BoxFit.cover,), 
                     
                         ),
                        SizedBox(height: 5.0,),
                          Text('repairing',
                          style: TextStyle(color:Color(0xFF2C2C2C) , fontSize:16.0, fontWeight: FontWeight.bold),
                              ),
                  ],
                ),
                SizedBox(width: 50.0,),
                 Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(color:  Color(0xFF1C1C1C), borderRadius: BorderRadius.circular(40)),
                      child:
                      Image.asset("assets/images/cleaning.png", height: 40,width: 40,fit: BoxFit.cover,), 
                     
                         ),
                        SizedBox(height: 5.0,),
                          Text('cleaning',
                          style: TextStyle(color:Color(0xFF2C2C2C) , fontSize:16.0, fontWeight: FontWeight.bold),
                              ),
                  ],
                ),
                SizedBox(width: 50.0,),
                 Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(color:  Color(0xFF1C1C1C), borderRadius: BorderRadius.circular(40)),
                      child:
                      Image.asset("assets/images/plumbing.png", height: 40,width: 40,fit: BoxFit.cover,), 
                     
                         ),
                        SizedBox(height: 5.0,),
                          Text('plumbing',
                          style: TextStyle(color:Color(0xFF2C2C2C) , fontSize:16.0, fontWeight: FontWeight.bold),
                              ),
                  ],
                )
              ],
              ),
              SizedBox(height: 20.0,),
      
     ],
            ),
          ),
  
          SizedBox(height: 10.0,),
    Padding(
            padding: const EdgeInsets.only(left: 10,top: 10),
            child: Text('Popular Services',
                 style: TextStyle(color: Color(0xFF2C2C2C) , fontSize:22.0, fontWeight: FontWeight.bold),
                  ),
          ),
          SizedBox(height: 10.0,),
          Container(
           
            padding: EdgeInsets.only(left: 10.0,top: 8.0,bottom: 8.0),
            margin: EdgeInsets.only(left: 10,right: 10,),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(color: Color(0xFF1C1C1C),borderRadius: BorderRadius.circular(10)
            
          ),
         child:Row(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset('assets/images/girl.jpg',height: 50,width: 50, fit: BoxFit.cover,)
            ),
            SizedBox(width: 10.0,),
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Row(children: [
                Icon(Icons.star,color:  Color(0xFFC88A19),
                ),
                SizedBox(width: 4.0,),
                Text('4.5',
                 style: TextStyle(color:Colors.white , fontSize:16.0, fontWeight: FontWeight.bold),
                  ),
    
              ],
              ),
              
              Text('Home cleaning',
               style: TextStyle(color: Color(0xFFFFFFFF) , fontSize:15.0, fontWeight: FontWeight.bold),
              ),
               Text('by shivani sharma',
               style: TextStyle(color:Color(0xFFBDBDBD), fontSize:15.0,fontWeight: FontWeight.w500 ),
              ),
              
              Row(
                children: [
                Container( width: 90,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Color(0xFF000000),
                 borderRadius: BorderRadius.circular(5) ),
                   child: Center(
                     child: Text('\$24/Hours',
                                  style: TextStyle(color:Color(0xFFFFFFFF) ,fontSize:14.0,fontWeight: FontWeight.bold),
                                 ),
                   ),
    
                ),
                SizedBox(width: 20,),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Book()));
                  },
                  child: Container( width: 90,
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Color(0xFFC88A19),
                   borderRadius: BorderRadius.circular(5) ),
                     child: Center(
                       child: Text('Book Now',
                      style: TextStyle(color:Color(0xFF000000) ,fontSize:14.0,fontWeight: FontWeight.bold),
                      ),
                     ),
                   
                                ),
                ),
            ],
            )
         ],
         ),
          ],
               ) 
               ),
              SizedBox(height: 10.0,),
          Container(
           
            padding: EdgeInsets.only(left: 10.0,top: 8.0,bottom: 8.0),
            margin: EdgeInsets.only(left: 10,right: 10,),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(color: Color(0xFF1C1C1C),borderRadius: BorderRadius.circular(10)
            
          ),
         child:Row(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset('assets/images/boy1.jpg',height: 50,width: 50, fit: BoxFit.cover,)
            ),
            SizedBox(width: 10.0,),
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Row(children: [
                Icon(Icons.star,color:  Color(0xFFC88A19),
                ),
                SizedBox(width: 4.0,),
                Text('4.5',
                 style: TextStyle(color:Colors.white , fontSize:16.0, fontWeight: FontWeight.bold),
                  ),
    
              ],
              ),
              
              Text('Reparing',
               style: TextStyle(color: Color(0xFFFFFFFF) , fontSize:15.0, fontWeight: FontWeight.bold),
              ),
               Text('by Adeel Kumar',
               style: TextStyle(color:Color(0xFFBDBDBD), fontSize:15.0,fontWeight: FontWeight.w500 ),
              ),
              
              Row(
                children: [
                Container( width: 90,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Color(0xFF000000),
                 borderRadius: BorderRadius.circular(5) ),
                   child: Center(
                     child: Text('\$18/Hours',
                                  style: TextStyle(color:Color(0xFFFFFFFF) ,fontSize:14.0,fontWeight: FontWeight.bold),
                                 ),
                   ),
    
                ),
                SizedBox(width: 20,),
                Container( width: 90,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Color(0xFFC88A19),
                 borderRadius: BorderRadius.circular(5) ),
                   child: Center(
                     child: Text('Book Now',
                    style: TextStyle(color:Color(0xFF000000) ,fontSize:14.0,fontWeight: FontWeight.bold),
                    ),
                   ),
                 
              ),
            ],
            )
         ],
         ),
          ],
               ) 
               ),
            SizedBox(height: 10.0,),
          Container(
           
            padding: EdgeInsets.only(left: 10.0,top: 8.0,bottom: 8.0),
            margin: EdgeInsets.only(left: 10,right: 10,),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(color: Color(0xFF1C1C1C),borderRadius: BorderRadius.circular(10)
            
          ),
         child:Row(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset('assets/images/boy2.jpg',height: 50,width: 50, fit: BoxFit.cover,)
            ),
            SizedBox(width: 10.0,),
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Row(children: [
                Icon(Icons.star,color:  Color(0xFFC88A19),
                ),
                SizedBox(width: 4.0,),
                Text('4.5',
                 style: TextStyle(color:Colors.white , fontSize:16.0, fontWeight: FontWeight.bold),
                  ),
    
              ],
              ),
              
              Text('plumbing',
               style: TextStyle(color: Color(0xFFFFFFFF) , fontSize:15.0, fontWeight: FontWeight.bold),
              ),
               Text('by Imran khan',
               style: TextStyle(color:Color(0xFFBDBDBD), fontSize:15.0,fontWeight: FontWeight.w500 ),
              ),
              
              Row(
                children: [
                Container( width: 90,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Color(0xFF000000),
                 borderRadius: BorderRadius.circular(5) ),
                   child: Center(
                     child: Text('\$18/Hours',
                                  style: TextStyle(color:Color(0xFFFFFFFF) ,fontSize:14.0,fontWeight: FontWeight.bold),
                                 ),
                   ),
    
                ),
                SizedBox(width: 20,),
                Container( width: 90,
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Color(0xFFC88A19),
                 borderRadius: BorderRadius.circular(5) ),
                   child: Center(
                     child: Text('Book Now',
                    style: TextStyle(color:Color(0xFF000000) ,fontSize:14.0,fontWeight: FontWeight.bold),
                    ),
                   ),
                 
              ),
            ],
            )
         ],
         ),
          ],
               ) 
               )
    
               
               ],
    ),
    
    
               
               
    ),
    
    
               
    ),
  

   
               
               
            );
  }
  }
       
 



       
           
  
  

 