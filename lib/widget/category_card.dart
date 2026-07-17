// import 'package:flutter/material.dart';
//
// class CategoryCard extends StatelessWidget {
//
//   final String title;
//
//   final VoidCallback onTap;
//
//   const CategoryCard({
//     super.key,
//     required this.title,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     return InkWell(
//
//       onTap: onTap,
//
//       child: Card(
//
//         elevation: 3,
//
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(15),
//         ),
//
//         child: Center(
//
//           child: Padding(
//             padding: const EdgeInsets.all(10),
//             child: Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//
//         ),
//
//       ),
//
//     );
//
//   }
//
// }

import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const CategoryCard({super.key, required this.title, required this.onTap});

  IconData getIcon() {
    switch (title.toLowerCase()) {
      case "electronics":
        return Icons.headphones;
      case "jewelery":
        return Icons.diamond_outlined;
      case "men's clothing":
        return Icons.checkroom;
      case "women's clothing":
        return Icons.shopping_bag;
      default:
        return Icons.grid_view_rounded;
    }
  }

  Color getColor() {
    switch (title.toLowerCase()) {
      case "electronics":
        return const Color(0xffEEF4FF);

      case "jewelery":
        return const Color(0xffFFF8E8);

      case "men's clothing":
        return const Color(0xffEEFBEF);

      case "women's clothing":
        return const Color(0xffFFF1F6);

      default:
        return Colors.grey.shade100;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: getColor(),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(getIcon(), size: 45, color: Colors.indigo),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "View Products",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
