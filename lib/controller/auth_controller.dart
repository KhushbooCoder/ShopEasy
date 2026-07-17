// import 'package:flutter/material.dart';
//
// class AuthController {
//
//   final nameController = TextEditingController();
//
//   final emailController = TextEditingController();
//
//   final passwordController = TextEditingController();
//
//   final confirmPasswordController =
//   TextEditingController();
//
// }

//
// import 'package:flutter/material.dart';
//
// class AuthController {
//
//   TextEditingController nameController =
//   TextEditingController();
//
//   TextEditingController emailController =
//   TextEditingController();
//
//   TextEditingController passwordController =
//   TextEditingController();
//
//   TextEditingController confirmPasswordController =
//   TextEditingController();
//
//
//
// }

// import 'package:flutter/material.dart';
//
// import '../helper/shared_pref.dart';
// import '../helper/validator.dart';
// import '../routes/app_routes.dart';
//
// class AuthController {
//   TextEditingController nameController = TextEditingController();
//
//   TextEditingController emailController = TextEditingController();
//
//   TextEditingController passwordController = TextEditingController();
//
//   TextEditingController confirmPasswordController = TextEditingController();
//
//   TextEditingController loginEmailController = TextEditingController();
//
//   TextEditingController loginPasswordController = TextEditingController();
//
//   Future<void> register(BuildContext context) async {
//     String name = nameController.text.trim();
//
//     String email = emailController.text.trim();
//
//     String password = passwordController.text.trim();
//
//     String confirmPassword = confirmPasswordController.text.trim();
//
//     if (Validator.isEmpty(name)) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("Enter Full Name")));
//
//       return;
//     }
//
//     if (Validator.isEmpty(email)) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("Enter Email")));
//
//       return;
//     }
//
//     if (!Validator.isEmail(email)) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("Enter Valid Email")));
//
//       return;
//     }
//
//     if (password.length < 6) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Password should be at least 6 characters"),
//         ),
//       );
//
//       return;
//     }
//
//     if (confirmPassword.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Enter Confirm Password"),
//         ),
//       );
//       return;
//     }
//
//     if (password != confirmPassword) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Password doesn't match"),
//         ),
//       );
//       return;
//     }
//
//     await SharedPref.saveUser(name: name, email: email, password: password);
//
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(const SnackBar(content: Text("Registration Successful")));
//
//     Navigator.pushReplacementNamed(context, AppRoutes.login);
//   }
//
//   Future<void> login(BuildContext context) async {
//
//     String email =
//     loginEmailController.text.trim();
//
//     String password =
//     loginPasswordController.text.trim();
//
//     if (email.isEmpty) {
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Enter Email"),
//         ),
//       );
//
//       return;
//     }
//
//     if (password.isEmpty) {
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Enter Password"),
//         ),
//       );
//
//       return;
//     }
//
//     String savedEmail =
//     await SharedPref.getEmail();
//
//     String savedPassword =
//     await SharedPref.getPassword();
//
//     if (email == savedEmail &&
//         password == savedPassword) {
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Login Successful"),
//         ),
//       );
//
//       Navigator.pushReplacementNamed(
//         context,
//         AppRoutes.dashboard,
//       );
//
//     } else {
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             "Invalid Email or Password",
//           ),
//         ),
//       );
//
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ model/user_model.dart';
import '../helper/shared_pref.dart';
import '../helper/validator.dart';
import '../routes/app_routes.dart';

class AuthController {
  // Register Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  // Login Controllers
  TextEditingController loginEmailController = TextEditingController();
  TextEditingController loginPasswordController = TextEditingController();

  // ==========================
  // Register Function
  // ==========================
  Future<void> register(BuildContext context) async {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    // Name Validation
    if (Validator.isEmpty(name)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Enter Full Name",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Email Validation
    if (Validator.isEmpty(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter Email", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!Validator.isEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Enter Valid Email",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Password Validation
    if (Validator.isEmpty(password)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Enter Password",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Password should be at least 6 characters",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Confirm Password Validation
    if (Validator.isEmpty(confirmPassword)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Enter Confirm Password",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Password doesn't match",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Save User
    List<UserModel> users = await SharedPref.getUsers();

    // Check email already exists
    bool exists = users.any((user) => user.email == email);

    if (exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Email already registered",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Add New User
    users.add(UserModel(name: name, email: email, password: password));

    // Save List
    await SharedPref.saveUsers(users);
    // print("========== REGISTER ==========");
    // print("Total Users = ${users.length}");
    //
    // for (var user in users) {
    //   print(
    //     "Name: ${user.name}, Email: ${user.email}, Password: ${user.password}",
    //   );
    // }
    //
    // await SharedPref.setRegistered();

    List<UserModel> checkUsers = await SharedPref.getUsers();

    print("After Save = ${checkUsers.length}");

    for (var u in checkUsers) {
      print("${u.name} ${u.email}");
    }

    await SharedPref.setRegistered();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Registration Successful",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),
    );
    // final prefs = await SharedPreferences.getInstance();

    //await prefs.setString("user_name", nameController.text);
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  // ==========================
  // Login Function
  // ==========================
  Future<void> login(BuildContext context) async {
    String email = loginEmailController.text.trim();
    String password = loginPasswordController.text.trim();

    // Email Validation
    if (Validator.isEmpty(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Enter Email", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!Validator.isEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Enter Valid Email",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Password Validation
    if (Validator.isEmpty(password)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Enter Password",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    bool registered = await SharedPref.isRegistered();

    if (!registered) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "You are not registered. Please register to continue.",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Get Saved Data
    List<UserModel> users = await SharedPref.getUsers();
    // print("========== USERS IN STORAGE ==========");
    //
    // for (var user in users) {
    //   print(
    //     "Name: ${user.name}, Email: ${user.email}, Password: ${user.password}",
    //   );
    // }


    debugPrint("========== BEFORE LOGIN ==========");
    debugPrint("Total Users: ${users.length}");

    for (var user in users) {
      debugPrint(
        "Name: ${user.name}, Email: ${user.email}, Password: ${user.password}",
      );
    }

    UserModel? currentUser;

    for (var user in users) {
      if (user.email == email && user.password == password) {
        currentUser = user;
        break;
      }
    }

    // Login Check
    if (currentUser != null) {

      print("========== LOGIN SUCCESS ==========");
      print("Logged User : ${currentUser.name}");
      print("Email : ${currentUser.email}");

      await SharedPref.setLoggedIn();
      await SharedPref.saveCurrentUser(currentUser);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Login Successful",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacementNamed(
        context,
        AppRoutes.dashboard,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Invalid Email or Password",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),

      );
    }
  }

  // // Dispose Controllers
  // void dispose() {
  //   nameController.dispose();
  //   emailController.dispose();
  //   passwordController.dispose();
  //   confirmPasswordController.dispose();
  //   loginEmailController.dispose();
  //   loginPasswordController.dispose();
  // }
}
