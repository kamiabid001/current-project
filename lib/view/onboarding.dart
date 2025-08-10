import "package:flutter/material.dart";
class Onboarding  extends StatefulWidget {
  const Onboarding({super.key});
 @override
  State<Onboarding> createState() =>OnboardingState();
}
class OnboardingState extends State<Onboarding> {



  List onboardingData=[                    //map create
    {
      'images': 'assets/images/onboarding1.png',
      'title': 'welcome to quickfix Services',
      'descripton':' Your one-stop solution for all home maintenance needs — fast, reliable, and hassle-free!',
    },
    {
            'images': 'assets/images/onboarding2.png',
            'title': 'All Home Services in One App',
            'description': 'From plumbing and home cleaning to AC repair — we’ve got skilled professionals ready to help, anytime!',


    },
    {
                  'images': 'assets/images/onboarding3.png',
                 'title': 'Book Services in Seconds',
          'description': 'Just a few taps and your service is booked! Quick, convenient, and tailored to your schedule.'


    },


     {
                  'images': 'assets/images/onboarding4.png',
                 'title': 'Book Services in Seconds',
          'description': 'Just a few taps and your service is booked! Quick, convenient, and tailored to your schedule.'


    },


  ];
   Color backgroundBeige = Color(0xFFF5F0E1);
 Color mustardGold = Color(0xFFF2B705);
 Color textBlack = Color(0xFF1E1E1E);
 Color textGray = Color(0xFF3E3E3E);
 PageController pageController=PageController();
 continueMethod(){              //continue method call krwaya jab b skip krain gy continue methos call ho ga sari screen ko skip kr k home screen per render kr jay ga

 }

  @override
  Widget build(BuildContext context) {
    
return Scaffold(
  backgroundColor: Color(0xFFF5F0E1),
  appBar: AppBar(
    elevation: 0,
    backgroundColor: Colors.transparent,
    actions: [
      TextButton(onPressed: continueMethod,
       child:Text(
        'Skip',
        style: TextStyle(color:Color (0xFFF2B705),fontSize: 20,
       ) 
       )
  )
  ],
  ),
  body: Stack(children: [
    PageView.builder(
    scrollDirection: Axis.horizontal,
    controller: pageController,
    itemCount: onboardingData.length,  //jo item build krne hain wo kitne chahie ap ko
    itemBuilder: (context, index) {
      return(Column(children: [
        Image.asset(onboardingData[index]['images']??''),
       Text(
          onboardingData[index]['title']??'',style: TextStyle(fontSize: 20, color:Color(0xFF1E1E1E) 
         ),
        ),
       SizedBox(height: 20,),
        Text(
          onboardingData[index]['description']??'',style: TextStyle(fontSize: 20, color:Color(0xFF3E3E3E)
          ),
     )
      ],

      )
      );
    }
  )
  ],
  ),
 
);
  }
}