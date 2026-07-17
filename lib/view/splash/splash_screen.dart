// import 'package:flutter/material.dart';
//
// import '../../utils/app_images.dart';
//
// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//
//           Positioned.fill(
//             child: Image.asset(
//               AppImages.splashBg,
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           Center(
//             child: Image.asset(
//               AppImages.logo,
//               width: 180,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../../controller/splash_controller.dart';
import '../../helper/shared_pref.dart';
import '../../routes/app_routes.dart';
import '../../utils/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController controller = SplashController();


  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  Future<void> checkLogin() async {
    await Future.delayed(const Duration(seconds: 3));
    bool loggedIn = await SharedPref.isLoggedIn();

    if (loggedIn) {
      Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: Image.asset(AppImages.splashBg, fit: BoxFit.cover),
          ),

          /// Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 2),

                /// Logo
                Image.asset(AppImages.logo, width: 150, height: 150),

                //  SizedBox(height: 20),

                /// App Name
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Shop",
                        style: TextStyle(
                          fontSize: 44,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: "Easy",
                        style: TextStyle(
                          fontSize: 44,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFFDCCBFF),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),

                /// Tagline
                Text(
                  "Smart Shopping, Easy Life",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    letterSpacing: .5,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                ///  SizedBox(height: 27),

                /// Loader
                Spacer(),

                /// Loader
                SizedBox(
                  width: 38,
                  height: 38,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                ),

                SizedBox(height: 18),

                Text(
                  "Loading...",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 70),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../../utils/app_images.dart';
//
// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           /// Background
//           Positioned.fill(
//             child: Image.asset(
//               AppImages.splashBg,
//               fit: BoxFit.cover,
//               width: double.infinity,
//               height: double.infinity,
//             ),
//           ),
//
//           SafeArea(
//             child: Column(
//               children: [
//                 const Spacer(flex: 2),
//
//                 /// Logo
//                 Image.asset(
//                   AppImages.logo,
//                   width: 150,
//                   height: 150,
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 /// App Name
//                 RichText(
//                   text: const TextSpan(
//                     children: [
//                       TextSpan(
//                         text: "Shop",
//                         style: TextStyle(
//                           fontSize: 44,
//                           fontWeight: FontWeight.w800,
//                           color: Colors.white,
//                         ),
//                       ),
//                       TextSpan(
//                         text: "Easy",
//                         style: TextStyle(
//                           fontSize: 44,
//                           fontWeight: FontWeight.w800,
//                           color: Color(0xFFDCCBFF),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 /// Tagline
//                 const Text(
//                   "Smart Shopping, Easy Life",
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 17,
//                     fontWeight: FontWeight.w500,
//                     letterSpacing: .5,
//                   ),
//                 ),
//
//                 const Spacer(),
//
//                 /// Loader
//                 const SizedBox(
//                   width: 38,
//                   height: 38,
//                   child: CircularProgressIndicator(
//                     color: Colors.white,
//                     strokeWidth: 3,
//                   ),
//                 ),
//
//                 const SizedBox(height: 18),
//
//                 const Text(
//                   "Loading...",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//
//                 const SizedBox(height: 70),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
