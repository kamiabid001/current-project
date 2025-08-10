import "package:flutter/material.dart";
import "package:services_provider_app/view/log in.dart";
import 'package:services_provider_app/utiles/app colors.dart' show AppColors;
import 'package:services_provider_app/buttons/custom button.dart';
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => signupState();
}

class signupState extends State<Signup> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.only(top: 50.0),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.lightBase,
                  AppColors.mediumDark,
                  AppColors.darker,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Padding(
                  padding: EdgeInsets.only(left: 30.0),
                  child: Text(
                    'Create Your\n Account',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 32.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                // Black Container with Input Fields and Buttons
                Container(
                  padding: const EdgeInsets.only(top: 38.0, left: 30.0, right: 30.0),
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  decoration:  BoxDecoration(
                    color: AppColors.black,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        'Name',
                        style: TextStyle(
                          color: AppColors.lightBase,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Enter your Name',
                          prefixIcon: Icon(Icons.person_2_outlined),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                       Text(
                        'Email',
                        style: TextStyle(
                          color: AppColors.lightBase,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Enter your Email',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                       Text(
                        'Password',
                        style: TextStyle(
                          color: AppColors.lightBase,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                       TextField(
                        obscureText: _obscureText,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Enter your Password',
                          prefixIcon: Icon(Icons.password_outlined),
                            suffixIcon: IconButton(
                            icon: Icon(
                              _obscureText ? Icons.visibility_off : Icons.visibility,
                              color: AppColors.lightBase,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                          ),
                        ),
                      ),
                        
                      
                      const SizedBox(height: 30.0),

                      // Sign Up Button
                      CustomButton(
                        text: 'Sign up',
                        onPressed: () {
                          // my sign-up logic
                        },
                        
                      ),

                      const SizedBox(height: 25.0),

                      // "Already have an account?" inside the black container
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Already have an account? ",
                            style: TextStyle(
                              color: AppColors.lightBase,
                              fontSize: 16.0,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const Signin()),
                              );
                            },
                            child: const Text(
                              'Log In',
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                decorationThickness: 1.5,
                                decorationColor: Colors.blue,
                                color: AppColors.lightBlue,
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
