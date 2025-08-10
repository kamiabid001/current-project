import "package:flutter/material.dart";

class Book  extends StatefulWidget {
  const Book({super.key});
 @override
  State<Book> createState() =>bookState();
}
class bookState extends State<Book> {
  @override
  Widget build(BuildContext context) {
    
return Scaffold(
  body: 
     SingleChildScrollView(
       child: Container( 
           margin: EdgeInsets.only(top: 40.0, left: 10.0,right: 10.0),
             
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(color:Color(0xFF2E2E2E),borderRadius: BorderRadius.circular(10)),child: Icon(Icons.arrow_back_ios_new_outlined,color: Colors.white,),
            ),
          ),
          SizedBox(height: 20.0,),
          Container(
            padding: EdgeInsets.only(left: 10, top: 10.0),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(gradient: LinearGradient(colors:[
                  
                 
                  Color(0xFFF9F1E8), // base
                  Color(0xFFE3CDB2), // medium-dark
                  Color(0xFFC7A983), // darker
                  
                   
                  ],
                    begin:
                     Alignment.topLeft,
                  end: Alignment.bottomRight,),
                 borderRadius: BorderRadius.circular(10) ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Home cleaning',
                        style: TextStyle(color:Color(0xFF2E2E2E) , fontSize: 23.0, fontWeight: FontWeight.bold),
                            ),
             
                         Text('by shivani sharma',
                     style: TextStyle(color:Colors.grey[600], fontSize:18.0,fontWeight: FontWeight.w500 ),
                    ),
             
                  ],
                ),
                SizedBox(width: 40.0,),
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(color: Color(0xFFC88A19),borderRadius: BorderRadius.circular(10)),
                  child: Text('\$40/hours',
                        style: TextStyle(color:Color(0xFF2E2E2E) , fontSize: 20.0, fontWeight: FontWeight.bold),
                            ),
                )
              ],
            ),
            SizedBox(height: 10.0,),
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/girl.jpg',height: 180,width: 100,fit: BoxFit.cover,)),
              SizedBox(width: 10,),
              ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/cleaning1.jpg',height: 180,width:100,fit: BoxFit.fill,)),
              SizedBox(width: 10,),
              ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/cleaning2.jpg',height: 180,width: 100,fit: BoxFit.fill,)),
           SizedBox(width: 10.0,)
           ],
           
         ),
              SizedBox(height: 20.0,),
             
          ],
          ),
           ),
       SizedBox(height: 20,),
           Text('A sparkling home without the hassle.'
         'Our Home Cleaning service is specially designed for those who want a clean, hygienic, and fresh space without wasting time.'
         'Trained professionals clean every corner, whether it\'s the bedroom, kitchen, or bathroom.\n'
          "What's included:\n"
         "✅ Dusting & vacuuming\n"
         "✅ Floor sweeping & mopping\n"
         "✅ Bathroom & kitchen sanitization\n"
         "✅ Trash removal\n"
         "✅ Optional: Window and mirror cleaning"
       ,style: TextStyle(color:Color(0xFF2E2E2E) , fontSize: 16.0, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(height: 20.0,),
                            Row(children: [
                              Material(
                                elevation: 3.0,
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
                                  child: Icon(Icons.alarm,size: 40,)),
                              ),
                     SizedBox(width:20.0),
                              Text('10:00 AM',
                        style: TextStyle(color:Color(0xFF2E2E2E) , fontSize: 23.0, fontWeight: FontWeight.bold),
                            ),
                            ],),

                             SizedBox(height: 30.0,),
                            Row(children: [
                              Material(
                                elevation: 3.0,
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
                                  child: Icon(Icons.calendar_month,size: 40,)),
                              ),
                     SizedBox(width:20.0),
                              Text('20-4-2025',
                        style: TextStyle(color:Color(0xFF2E2E2E) , fontSize: 23.0, fontWeight: FontWeight.bold),
                            ),
                            ],
                            ),
                            SizedBox(height: 40.0,),
                            Container(
                              height: 60,
                              decoration: BoxDecoration(color:Color(0xFF2E2E2E),borderRadius: BorderRadius.circular(10)),
                              
                            width: MediaQuery.of(context).size.width,
                            child: Center(
                              child: Text('Book Now',
                                                      style: TextStyle(color:Color(0xFFC88A19) , fontSize: 23.0, fontWeight: FontWeight.bold),
                              ),
                            ),
                            ),
            ],
          )
          ),
     ),
     
  
);  
  

  

  }
}