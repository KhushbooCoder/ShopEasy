import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../ model/user_model.dart';

class SharedPref {
  /// Save User Data
  // static Future<void> saveUser({
  //   required String name,
  //   required String email,
  //   required String password,
  // }) async {
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   await prefs.setString("name", name);
  //   await prefs.setString("email", email);
  //   await prefs.setString("password", password);
  // }

  static Future<void> saveUsers(List<UserModel> users) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data = users.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList("users", data);
  }

  // Get All Users
  static Future<List<UserModel>> getUsers() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data = prefs.getStringList("users") ?? [];

    return data.map((e) => UserModel.fromJson(jsonDecode(e))).toList();
  }

  // Save Current User
  static Future<void> saveCurrentUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("currentUser", jsonEncode(user.toJson()));
  }

  // Get Current User
  static Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString("currentUser");

    if (data == null) return null;

    return UserModel.fromJson(jsonDecode(data));
  }

  // static Future<String> getEmail() async {
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   return prefs.getString("email") ?? "";
  // }

  // static Future<String> getPassword() async {
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   return prefs.getString("password") ?? "";
  // }

  // static Future<String> getName() async {
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   return prefs.getString("name") ?? "";
  // }

  static Future<void> setRegistered() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isRegistered", true);
  }

  static Future<bool> isRegistered() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isRegistered") ?? false;
  }

  static Future<void> saveCart(String cartJson) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("cart", cartJson);
  }

  static Future<String> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("cart") ?? "";
  }

  static Future<void> setLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLoggedIn", true);
  }

  // static Future<void> logout() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setBool("isLoggedIn", false);
  // }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("isLoggedIn", false);

    await prefs.remove("currentUser");
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isLoggedIn") ?? false;
  }

  static Future<void> saveFavorite(String data) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("favorite", data);
  }

  static Future<String> getFavorite() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("favorite") ?? "";
  }
}
