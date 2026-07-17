// import 'dart:async';
// import 'package:flutter/material.dart';
//
// import '../helper/shared_pref.dart';
// import '../routes/app_routes.dart';
//
// class SplashController {
//   void startSplash(BuildContext context) {
//     Timer(
//       const Duration(seconds: 3),
//           () {
//             Future<void> startSplash(BuildContext context) async {
//
//               await Future.delayed(
//                 const Duration(seconds: 3),
//               );
//
//               bool isRegistered =
//               await SharedPref.isRegistered();
//
//               if (isRegistered) {
//
//                 Navigator.pushReplacementNamed(
//                   context,
//                   AppRoutes.login,
//                 );
//
//               } else {
//
//                 Navigator.pushReplacementNamed(
//                   context,
//                   AppRoutes.register,
//                 );
//
//               }
//
//             }
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../helper/shared_pref.dart';
import '../routes/app_routes.dart';

class SplashController {
  Future<void> startSplash(BuildContext context) async {
    // 3 seconds wait
    await Future.delayed(Duration(seconds: 3));

    // Check user registered or not
    bool isRegistered = await SharedPref.isRegistered();

    if (isRegistered) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.register);
    }
  }
}
