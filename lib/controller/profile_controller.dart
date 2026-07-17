import 'package:flutter/material.dart';

import '../helper/shared_pref.dart';
import '../routes/app_routes.dart';

class ProfileController {
  String userName = "";
  String userEmail = "";

  Future<void> loadUser() async {
    final user = await SharedPref.getCurrentUser();

    if (user != null) {
      userName = user.name;
      userEmail = user.email;
    }
  }

  Future<void> logout(BuildContext context) async {
    await SharedPref.logout();

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
          (route) => false,
    );
  }
}