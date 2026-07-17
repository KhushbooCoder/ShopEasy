// import 'package:flutter/material.dart';
//
// import '../../controller/auth_controller.dart';
// import '../../widget/custom_button.dart';
// import '../../widget/custom_textfield.dart';
//
// class RegisterScreen extends StatelessWidget {
//   RegisterScreen({super.key});
//
//   final AuthController controller = AuthController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF7F8FC),
//
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(25),
//
//           child: Column(
//             children: [
//
//               const SizedBox(height: 40),
//
//               const CircleAvatar(
//                 radius: 45,
//                 backgroundColor: Color(0xff6C63FF),
//                 child: Icon(
//                   Icons.person_add,
//                   color: Colors.white,
//                   size: 45,
//                 ),
//               ),
//
//               const SizedBox(height: 25),
//
//               const Text(
//                 "Create Account",
//                 style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//
//               const SizedBox(height: 8),
//
//               const Text(
//                 "Create your new account",
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontSize: 16,
//                 ),
//               ),
//
//               const SizedBox(height: 35),
//
//               CustomTextField(
//                 controller: controller.nameController,
//                 hintText: "Full Name",
//                 prefixIcon: Icons.person,
//               ),
//
//               const SizedBox(height: 18),
//
//               CustomTextField(
//                 controller: controller.emailController,
//                 hintText: "Email",
//                 prefixIcon: Icons.email,
//               ),
//
//               const SizedBox(height: 18),
//
//               CustomTextField(
//                 controller: controller.passwordController,
//                 hintText: "Password",
//                 prefixIcon: Icons.lock,
//                 obscureText: true,
//               ),
//
//               const SizedBox(height: 18),
//
//               CustomTextField(
//                 controller:
//                 controller.confirmPasswordController,
//                 hintText: "Confirm Password",
//                 prefixIcon: Icons.lock_outline,
//                 obscureText: true,
//               ),
//
//               const SizedBox(height: 35),
//
//               CustomButton(
//                 title: "Register",
//                 onTap: () {},
//               ),
//
//               const SizedBox(height: 25),
//
//               Row(
//                 mainAxisAlignment:
//                 MainAxisAlignment.center,
//                 children: [
//
//                   const Text(
//                     "Already have an account?",
//                   ),
//
//                   TextButton(
//                     onPressed: () {},
//
//                     child: const Text(
//                       "Login",
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../controller/auth_controller.dart';
import '../../utils/app_images.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_textfield.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final AuthController controller = AuthController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top Section
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Sign up to start shopping",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),

                  Image.asset(AppImages.register, height: 110, width: 110),
                ],
              ),

              SizedBox(height: 20),

              /// Name
              Text(
                "Full Name",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),

              SizedBox(height: 8),

              CustomTextField(
                controller: controller.nameController,
                hintText: "Enter your full name",
                prefixIcon: Icons.person_outline,
              ),

              SizedBox(height: 15),

              /// Email
              Text(
                "Email",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),

              SizedBox(height: 8),

              CustomTextField(
                controller: controller.emailController,
                hintText: "Enter your email",
                prefixIcon: Icons.email_outlined,
              ),

              SizedBox(height: 15),

              /// Password
              Text(
                "Password",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),

              SizedBox(height: 8),

              CustomTextField(
                controller: controller.passwordController,
                hintText: "Create password",
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),

              SizedBox(height: 15),

              /// Confirm Password
              Text(
                "Confirm Password",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),

              SizedBox(height: 8),

              CustomTextField(
                controller: controller.confirmPasswordController,
                hintText: "Confirm your password",
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),

              SizedBox(height: 28),

              CustomButton(
                title: "Register",
                onTap: () {
                  controller.register(context);
                },
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(fontSize: 14),
                  ),

                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      " Login",
                      style: TextStyle(
                        color: Color(0xff6C63FF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
