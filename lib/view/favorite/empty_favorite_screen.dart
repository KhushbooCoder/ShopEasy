import 'package:flutter/material.dart';

class EmptyFavoriteScreen extends StatefulWidget {
  const EmptyFavoriteScreen({super.key});

  @override
  State<EmptyFavoriteScreen> createState() => _EmptyFavoriteScreenState();
}

class _EmptyFavoriteScreenState extends State<EmptyFavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.pink.shade50,
              child: const Icon(
                Icons.favorite_border,
                color: Colors.pink,
                size: 60,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "No Favorites Yet",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Add your favorite products",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}