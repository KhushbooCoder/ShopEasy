import 'package:flutter/material.dart';

import '../../controller/auth_controller.dart';
import '../../helper/shared_pref.dart';
import '../../routes/app_routes.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfield.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthController controller = AuthController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SizedBox(height: 60),

              Text(
                "Welcome Back",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 5),

              Text(
                "Login to continue shopping",
                style: TextStyle(color: Colors.grey),
              ),

              SizedBox(height: 35),

              Text("Email"),

              SizedBox(height: 8),

              CustomTextField(
                controller: controller.loginEmailController,
                hintText: "Enter your email",
                prefixIcon: Icons.email_outlined,
              ),

              SizedBox(height: 18),

              Text("Password"),

              SizedBox(height: 8),

              CustomTextField(
                controller: controller.loginPasswordController,
                hintText: "Enter your password",
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),

              SizedBox(height: 30),

              CustomButton(
                title: "Login",
                onTap: () {
                  controller.login(context);
                },
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?"),

                  //  TextButton(onPressed: () {}, child:  Text("Register")),
                  TextButton(
                    onPressed: () async {
                      bool registered = await SharedPref.isRegistered();

                      if (registered) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "You are already registered. Please login.",
                            ),
                          ),
                        );
                      } else {
                        Navigator.pushNamed(context, AppRoutes.register);
                      }
                    },
                    child: const Text("Register"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
