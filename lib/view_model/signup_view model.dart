import 'package:flutter/material.dart';

class SignupViewModel extends ChangeNotifier {
  String name = '';
  String email = '';
  String password = '';
  
  // Setters for updating values and notifying listeners
  void setName(String value) {
    name = value;
    notifyListeners();
  }

  void setEmail(String value) {
    email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    password = value;
    notifyListeners();
  }

  // Method to handle signup logic
  Future<void> signupUser() async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      throw Exception("All fields are required.");
    }
    // you can perform actual signup logic, e.g., calling an API
    print('User signed up with Name: $name, Email: $email, Password: $password');
    notifyListeners();
  }
}
