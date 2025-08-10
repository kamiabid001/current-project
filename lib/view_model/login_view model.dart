import 'package:flutter/material.dart';

class LoginView extends ChangeNotifier {
  String email = '';
  String password = '';
  
  // Method to validate and handle login logic
  Future<void> loginUser() async {
    // For simplicity, here is an example logic:
    if (email.isEmpty || password.isEmpty) {
      throw Exception("Email and Password cannot be empty.");
    }

    // Perform login API call or authentication logic here
    // Notify UI of changes
    notifyListeners();
  }

  // Setters for email and password
  void setEmail(String value) {
    email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    password = value;
    notifyListeners();
  }
}
