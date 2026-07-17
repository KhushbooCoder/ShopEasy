// import 'package:flutter/material.dart';
//
// class FavoriteScreen extends StatefulWidget {
//   const FavoriteScreen({super.key});
//
//   @override
//   State<FavoriteScreen> createState() => _FavoriteScreenState();
// }
//
// class _FavoriteScreenState extends State<FavoriteScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text("Favorites"),
//         centerTitle: true,
//       ),
//
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//
//             CircleAvatar(
//               radius: 60,
//               backgroundColor: Colors.pink.shade50,
//               child: const Icon(
//                 Icons.favorite_border,
//                 color: Colors.pink,
//                 size: 60,
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             const Text(
//               "No Favorites Yet",
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             const Text(
//               "Add your favorite products",
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controller/favorite_controller.dart';
import '../../provider/favorite_provider.dart';
import 'empty_favorite_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final FavoriteController controller = FavoriteController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites"), centerTitle: true),

      body: Consumer<FavoriteProvider>(
        builder: (context, provider, child) {
          if (FavoriteController.favoriteItems.isEmpty) {
            return const EmptyFavoriteScreen();
          }

          return GridView.builder(
            padding: const EdgeInsets.all(15),

            itemCount: FavoriteController.favoriteItems.length,

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: .70,
            ),

            itemBuilder: (context, index) {
              final item = FavoriteController.favoriteItems[index];

              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 5),
                  ],
                ),

                child: Padding(
                  padding: const EdgeInsets.all(10),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      /// Heart
                      Align(
                        alignment: Alignment.topRight,

                        child: GestureDetector(
                          onTap: () {
                            FavoriteController.removeFavorite(index);

                            context.read<FavoriteProvider>().refresh();

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Removed from Favorite"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },

                          child: const Icon(Icons.favorite, color: Colors.red),
                        ),
                      ),

                      /// Image
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Image.network(
                            item.product.image,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// Title
                      Text(
                        item.product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 5),

                      /// Category
                      Text(
                        item.product.category,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 8),

                      /// Price
                      Text(
                        "\$${item.product.price}",
                        style: const TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      /// Rating
                      // Row(
                      //   children: [
                      //     const Icon(
                      //       Icons.star,
                      //       color: Colors.orange,
                      //       size: 16,
                      //     ),
                      //
                      //     const SizedBox(width: 4),
                      //
                      //     Text(
                      //       item.product.rating.toString(),
                      //       style: const TextStyle(fontSize: 11),
                      //     ),
                      //
                      //     const Spacer(),
                      //
                      //     Text(
                      //       "(${item.product.ratingCount})",
                      //       style: const TextStyle(
                      //         color: Colors.grey,
                      //         fontSize: 12,
                      //       ),
                      //     ),
                      //   ],
                      // ),

                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 16,
                          ),

                          const SizedBox(width: 4),

                          Text(
                            item.product.rating.toString(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const Expanded(
                            child: SizedBox(),
                          ),

                          Flexible(
                            child: Text(
                              "(${item.product.ratingCount})",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.end,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      /// Add To Cart Button
                      // SizedBox(
                      //   width: double.infinity,
                      //   height: 36,
                      //
                      //   child: ElevatedButton.icon(
                      //     onPressed: () {
                      //       // Add To Cart Logic
                      //     },
                      //
                      //     style: ElevatedButton.styleFrom(
                      //       backgroundColor: Colors.orange,
                      //       foregroundColor: Colors.white,
                      //     ),
                      //
                      //     icon: const Icon(Icons.shopping_cart, size: 18),
                      //
                      //     label: const Text("Add"),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
