import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../../provider/bottom_nav_provider.dart';
import '../../routes/app_routes.dart';

class EmptyCartWidget extends StatelessWidget {
  const EmptyCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.orange.shade50,
            child: const Icon(
              Icons.shopping_cart_outlined,
              size: 60,
              color: Colors.orange,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Your Cart is Empty",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Add items to start shopping",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: 180,
            height: 50,

            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.dashboard,
                );
              },



              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),

              child: const Text(
                "Shop Now",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )

        ],
      ),
    );
  }
}