// import 'package:flutter/material.dart';
//
// import '../../controller/dashboard_controller.dart';
// import '../../widget/category_card.dart';
//
// class DashboardScreen extends StatelessWidget {
//
//   DashboardScreen({super.key});
//
//   final DashboardController controller =
//   DashboardController();
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text("Categories"),
//         centerTitle: true,
//       ),
//
//       body: FutureBuilder(
//         future: controller.getCategories(),
//         builder: (context, snapshot) {
//
//           // Loading
//           if (snapshot.connectionState ==
//               ConnectionState.waiting) {
//             return const Center(
//               child: CircularProgressIndicator(),
//             );
//
//           }
//
//           // No Data
//           if (!snapshot.hasData ||
//               snapshot.data!.isEmpty) {
//
//             return const Center(
//               child: Text("No Categories Found"),
//             );
//
//           }
//
//           final categories = snapshot.data!;
//
//           return GridView.builder(
//
//             padding: const EdgeInsets.all(15),
//
//             itemCount: categories.length,
//
//             gridDelegate:
//             const SliverGridDelegateWithFixedCrossAxisCount(
//
//               crossAxisCount: 2,
//
//               crossAxisSpacing: 15,
//
//               mainAxisSpacing: 15,
//
//               childAspectRatio: 1.3,
//
//             ),
//
//             itemBuilder: (context, index) {
//
//               return CategoryCard(
//
//                 title: categories[index].name,
//
//                 onTap: () {
//
//                   // Next Part
//                   // Product List Screen
//
//                 },
//
//               );
//
//             },
//
//           );
//
//         },
//
//       ),
//
//     );
//
//   }
//
// }

// import 'package:flutter/material.dart';
//
// import '../../controller/dashboard_controller.dart';
// import '../../routes/app_routes.dart';
// import '../../widget/category_card.dart';
//
// class DashboardScreen extends StatelessWidget {
//   DashboardScreen({super.key});
//
//   final DashboardController controller = DashboardController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.deepPurple,
//         elevation: 0,
//         centerTitle: true,
//         title: Text("Categories", style: TextStyle(color: Colors.white)),
//         leading: Icon(Icons.menu, color: Colors.white),
//         actions: [
//           Padding(
//             padding: EdgeInsets.only(right: 15),
//             child: Icon(Icons.shopping_cart_outlined, color: Colors.white),
//           ),
//         ],
//       ),
//
//       body: FutureBuilder(
//         future: controller.getCategories(),
//         builder: (context, snapshot) {
//           // Loading
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }
//
//           // No Data
//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(child: Text("No Categories Found"));
//           }
//
//           final categories = snapshot.data!;
//
//           return
//           //   GridView.builder(
//           //
//           //   padding: const EdgeInsets.all(15),
//           //
//           //   itemCount: categories.length,
//           //
//           //   gridDelegate:
//           //   const SliverGridDelegateWithFixedCrossAxisCount(
//           //
//           //     crossAxisCount: 2,
//           //
//           //     crossAxisSpacing: 15,
//           //
//           //     mainAxisSpacing: 15,
//           //
//           //     childAspectRatio: 1.3,
//           //
//           //   ),
//           //
//           //   itemBuilder: (context, index) {
//           //
//           //     return CategoryCard(
//           //
//           //       title: categories[index].name,
//           //
//           //       onTap: () {
//           //
//           //         // Next Part
//           //         // Product List Screen
//           //
//           //       },
//           //
//           //     );
//           //
//           //   },
//           //
//           // );
//           Padding(
//             padding: EdgeInsets.all(15),
//             child: Column(
//               children: [
//                 TextField(
//                   decoration: InputDecoration(
//                     hintText: "Search categories...",
//                     prefixIcon: Icon(Icons.search),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15),
//                       borderSide: BorderSide.none,
//                     ),
//                   ),
//                 ),
//
//                 SizedBox(height: 20),
//
//                 Expanded(
//                   child:
//                       // GridView.builder(
//                       //   itemCount: categories.length,
//                       //
//                       //   gridDelegate:
//                       //   SliverGridDelegateWithFixedCrossAxisCount(
//                       //     crossAxisCount: 2,
//                       //     crossAxisSpacing: 15,
//                       //     mainAxisSpacing: 15,
//                       //     childAspectRatio: .9,
//                       //   ),
//                       //
//                       //   itemBuilder: (context, index) {
//                       //     return CategoryCard(
//                       //       title: categories[index].name,
//                       //       onTap: () {
//                       //         Navigator.pushNamed(
//                       //
//                       //           context,
//                       //
//                       //           AppRoutes.productList,
//                       //
//                       //           arguments: categories[index].name,
//                       //
//                       //         );
//                       //       },
//                       //     );
//                       //   },
//                       // ),
//                       SizedBox(
//                         height: 90,
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: categories.length + 1,
//                           itemBuilder: (context, index) {
//                             IconData icon = Icons.category;
//
//                             String title = "All";
//
//                             if (index != 0) {
//                               title = categories[index - 1].name;
//
//                               if (title == "electronics") {
//                                 icon = Icons.headphones;
//                               } else if (title == "jewelery") {
//                                 icon = Icons.diamond_outlined;
//                               } else if (title == "men's clothing") {
//                                 icon = Icons.man;
//                               } else if (title == "women's clothing") {
//                                 icon = Icons.woman;
//                               }
//                             }
//
//                             return GestureDetector(
//                               onTap: () {
//                                 if (index != 0) {
//                                   Navigator.pushNamed(
//                                     context,
//
//                                     AppRoutes.productList,
//
//                                     arguments: categories[index - 1].name,
//                                   );
//                                 }
//                               },
//
//                               child: Container(
//                                 width: 80,
//
//                                 margin: const EdgeInsets.only(right: 12),
//
//                                 child: Column(
//                                   children: [
//                                     Container(
//                                       height: 55,
//
//                                       width: 55,
//
//                                       decoration: BoxDecoration(
//                                         color: index == 0
//                                             ? Colors.orange.shade100
//                                             : Colors.grey.shade200,
//
//                                         shape: BoxShape.circle,
//
//                                         border: index == 0
//                                             ? Border.all(
//                                                 color: Colors.orange,
//                                                 width: 2,
//                                               )
//                                             : null,
//                                       ),
//
//                                       child: Icon(icon, color: Colors.black87),
//                                     ),
//
//                                     const SizedBox(height: 8),
//
//                                     Text(
//                                       title,
//                                       textAlign: TextAlign.center,
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: TextStyle(
//                                         fontSize: 11,
//                                         color: index == 0
//                                             ? Colors.orange
//                                             : Colors.black54,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
//
// import '../../controller/dashboard_controller.dart';
// import '../../routes/app_routes.dart';
// import '../../widget/product_card.dart';
//
// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});
//
//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }
//
// class _DashboardScreenState extends State<DashboardScreen> {
//   /// Controller
//   DashboardController controller = DashboardController();
//
//   /// Selected Category
//   String selectedCategory = "All";
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//
//       appBar: AppBar(
//         backgroundColor: Colors.deepPurple,
//
//         elevation: 0,
//
//         centerTitle: true,
//
//         title: const Text(
//           "ShopEasy",
//
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//
//         leading: const Icon(Icons.menu, color: Colors.white),
//
//         actions: [
//           IconButton(
//             onPressed: () {},
//
//             icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
//           ),
//         ],
//       ),
//
//       body: Padding(
//         padding: const EdgeInsets.all(15),
//
//         child: Column(
//           children: [
//             /// Search Bar
//             TextField(
//               decoration: InputDecoration(
//                 hintText: "Search Products",
//
//                 prefixIcon: const Icon(Icons.search),
//
//                 filled: true,
//
//                 fillColor: Colors.white,
//
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(15),
//
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// Part 2
//             FutureBuilder(
//               future: controller.getCategories(),
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//
//                 if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                   return const SizedBox();
//                 }
//
//                 final categories = snapshot.data!;
//
//                 return SizedBox(
//                   height: 90,
//
//                   child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//
//                     itemCount: categories.length + 1,
//
//                     itemBuilder: (context, index) {
//                       String title = "All";
//                       IconData icon = Icons.category;
//
//                       if (index != 0) {
//                         title = categories[index - 1].name;
//
//                         if (title == "electronics") {
//                           icon = Icons.headphones;
//                         } else if (title == "jewelery") {
//                           icon = Icons.diamond_outlined;
//                         } else if (title == "men's clothing") {
//                           icon = Icons.checkroom;
//                         } else if (title == "women's clothing") {
//                           icon = Icons.shopping_bag;
//                         }
//                       }
//
//                       return GestureDetector(
//                         onTap: () {
//                           setState(() {
//                             selectedCategory = title;
//                           });
//                         },
//
//                         child: Container(
//                           width: 80,
//
//                           margin: const EdgeInsets.only(right: 12),
//
//                           child: Column(
//                             children: [
//                               Container(
//                                 height: 55,
//                                 width: 55,
//
//                                 decoration: BoxDecoration(
//                                   color: selectedCategory == title
//                                       ? Colors.orange.shade100
//                                       : Colors.white,
//
//                                   shape: BoxShape.circle,
//
//                                   border: Border.all(
//                                     color: selectedCategory == title
//                                         ? Colors.orange
//                                         : Colors.grey.shade300,
//
//                                     width: 2,
//                                   ),
//                                 ),
//
//                                 child: Icon(
//                                   icon,
//                                   color: selectedCategory == title
//                                       ? Colors.orange
//                                       : Colors.black,
//                                 ),
//                               ),
//
//                               const SizedBox(height: 8),
//
//                               Text(
//                                 title,
//
//                                 maxLines: 1,
//
//                                 overflow: TextOverflow.ellipsis,
//
//                                 textAlign: TextAlign.center,
//
//                                 style: TextStyle(
//                                   fontSize: 11,
//
//                                   fontWeight: FontWeight.w600,
//
//                                   color: selectedCategory == title
//                                       ? Colors.orange
//                                       : Colors.black54,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//
//             const SizedBox(height: 20),
//
//             /// Part 3
//             const SizedBox(height: 10),
//
//             /// Heading
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Special For You",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//
//                 TextButton(onPressed: () {}, child: const Text("See All")),
//               ],
//             ),
//
//             const SizedBox(height: 10),
//
//             // Expanded(
//             //   child: FutureBuilder(
//             //     future: selectedCategory == "All"
//             //         ? controller.getAllProducts()
//             //         : controller.getProductsByCategory(selectedCategory),
//             //
//             //     builder: (context, snapshot) {
//             //       if (snapshot.connectionState == ConnectionState.waiting) {
//             //         return const Center(child: CircularProgressIndicator());
//             //       }
//             //
//             //       if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             //         return const Center(child: Text("No Products Found"));
//             //       }
//             //
//             //       final products = snapshot.data!;
//             //
//             //       return
//             //       //   GridView.builder(
//             //       //
//             //       //   itemCount: products.length,
//             //       //
//             //       //   gridDelegate:
//             //       //   const SliverGridDelegateWithFixedCrossAxisCount(
//             //       //
//             //       //     crossAxisCount: 2,
//             //       //
//             //       //     crossAxisSpacing: 12,
//             //       //
//             //       //     mainAxisSpacing: 12,
//             //       //
//             //       //     childAspectRatio: .72,
//             //       //
//             //       //   ),
//             //       //
//             //       //   itemBuilder: (context, index) {
//             //       //
//             //       //     return ProductCard(
//             //       //
//             //       //       title: products[index].title,
//             //       //
//             //       //       image: products[index].image,
//             //       //
//             //       //       price: products[index].price,
//             //       //
//             //       //       onTap: () {
//             //       //
//             //       //         Navigator.pushNamed(
//             //       //
//             //       //           context,
//             //       //
//             //       //           AppRoutes.productDetail,
//             //       //
//             //       //           arguments: products[index].id,
//             //       //
//             //       //         );
//             //       //
//             //       //       },
//             //       //
//             //       //     );
//             //       //
//             //       //   },
//             //       //
//             //       // );
//             //       GridView.builder(
//             //         padding: EdgeInsets.all(12),
//             //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             //           crossAxisCount: 2,
//             //           crossAxisSpacing: 8,
//             //           mainAxisSpacing: 8,
//             //           childAspectRatio: 0.77,
//             //         ),
//             //
//             //         itemCount: products!.length,
//             //
//             //         itemBuilder: (context, index) {
//             //           final product = products[index];
//             //           return Container(
//             //             decoration: BoxDecoration(
//             //               color: Color(0xffE0E0E0),
//             //               borderRadius: BorderRadius.circular(10),
//             //             ),
//             //
//             //             child: Padding(
//             //               padding: EdgeInsets.all(10),
//             //
//             //               child: Column(
//             //                 crossAxisAlignment: CrossAxisAlignment.start,
//             //
//             //                 children: [
//             //                   /// Favorite Icon
//             //                   Align(
//             //                     alignment: Alignment.topRight,
//             //
//             //                     child: Container(
//             //                       padding: EdgeInsets.all(6),
//             //
//             //                       decoration: BoxDecoration(
//             //                         color: Color(0xffFF9F43),
//             //                         borderRadius: BorderRadius.circular(12),
//             //                       ),
//             //
//             //                       child: Icon(
//             //                         Icons.favorite_border,
//             //                         color: Colors.white,
//             //                         size: 20,
//             //                       ),
//             //                     ),
//             //                   ),
//             //
//             //                   /// Product Image
//             //                   Expanded(
//             //                     flex: 5,
//             //                     child: Center(
//             //                       child: Image.network(
//             //                         product.image,
//             //                         fit: BoxFit.contain,
//             //                       ),
//             //                     ),
//             //                   ),
//             //
//             //                   SizedBox(height: 10),
//             //
//             //                   /// Product Title
//             //                   Text(
//             //                     product.title,
//             //                     maxLines: 2,
//             //                     overflow: TextOverflow.ellipsis,
//             //
//             //                     style: TextStyle(
//             //                       fontSize: 16,
//             //                       fontWeight: FontWeight.bold,
//             //                     ),
//             //                   ),
//             //
//             //                   SizedBox(height: 6),
//             //
//             //                   /// Price
//             //                   // Row(
//             //                   //   mainAxisAlignment: .spaceAround,
//             //                   //   children: [
//             //                   //     Text(
//             //                   //       "\$${product.price}",
//             //                   //       style: TextStyle(
//             //                   //         fontSize: 20,
//             //                   //         fontWeight: FontWeight.bold,
//             //                   //         color: Colors.black,
//             //                   //       ),
//             //                   //     ),
//             //                   //
//             //                   //     /// Color Dots
//             //                   //     Row(
//             //                   //       children: [
//             //                   //         CircleAvatar(
//             //                   //           radius: 5,
//             //                   //           backgroundColor: Colors.black,
//             //                   //         ),
//             //                   //
//             //                   //         SizedBox(width: 5),
//             //                   //
//             //                   //         CircleAvatar(
//             //                   //           radius: 5,
//             //                   //           backgroundColor: Colors.red,
//             //                   //         ),
//             //                   //
//             //                   //         SizedBox(width: 5),
//             //                   //
//             //                   //         CircleAvatar(
//             //                   //           radius: 5,
//             //                   //           backgroundColor: Colors.orange,
//             //                   //         ),
//             //                   //
//             //                   //         SizedBox(width: 5),
//             //                   //
//             //                   //         CircleAvatar(
//             //                   //           radius: 5,
//             //                   //           backgroundColor: Colors.blue,
//             //                   //         ),
//             //                   //       ],
//             //                   //     ),
//             //                   //   ],
//             //                   // ),
//             //
//             //                   Row(
//             //                     children: [
//             //
//             //                       Expanded(
//             //                         child: Text(
//             //                           "\$${product.price}",
//             //                           overflow: TextOverflow.ellipsis,
//             //                           style: const TextStyle(
//             //                             fontSize: 18,
//             //                             fontWeight: FontWeight.bold,
//             //                           ),
//             //                         ),
//             //                       ),
//             //
//             //                       const SizedBox(width: 8),
//             //
//             //                       Row(
//             //                         mainAxisSize: MainAxisSize.min,
//             //                         children: const [
//             //
//             //                           CircleAvatar(
//             //                             radius: 4,
//             //                             backgroundColor: Colors.black,
//             //                           ),
//             //
//             //                           SizedBox(width: 3),
//             //
//             //                           CircleAvatar(
//             //                             radius: 4,
//             //                             backgroundColor: Colors.red,
//             //                           ),
//             //
//             //                           SizedBox(width: 3),
//             //
//             //                           CircleAvatar(
//             //                             radius: 4,
//             //                             backgroundColor: Colors.orange,
//             //                           ),
//             //
//             //                           SizedBox(width: 3),
//             //
//             //                           CircleAvatar(
//             //                             radius: 4,
//             //                             backgroundColor: Colors.blue,
//             //                           ),
//             //
//             //                         ],
//             //                       ),
//             //
//             //                     ],
//             //                   ),
//             //                 ],
//             //               ),
//             //             ),
//             //           );
//             //         },
//             //       );
//             //     },
//             //   ),
//             // ),
//             Expanded(
//               child: FutureBuilder(
//                 future: selectedCategory == "All"
//                     ? controller.getAllProducts()
//                     : controller.getProductsByCategory(selectedCategory),
//
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//
//                   if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                     return const Center(child: Text("No Products"));
//                   }
//
//                   final products = snapshot.data!;
//
//                   return GridView.builder(
//                     itemCount: products.length,
//
//                     gridDelegate:
//                         const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//
//                           crossAxisSpacing: 12,
//
//                           mainAxisSpacing: 12,
//
//                           childAspectRatio: .74,
//                         ),
//
//                     itemBuilder: (context, index) {
//                       return ProductCard(
//                         title: products[index].title,
//                         image: products[index].image,
//                         price: products[index].price,
//                         onTap: () {
//                           Navigator.pushNamed(
//                             context,
//                             AppRoutes.productDetail,
//                             arguments: products[index].id,
//                           );
//                         },
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

///   2nd

import 'package:ecommerce_project/view/favorite/empty_favorite_screen.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../controller/dashboard_controller.dart';
import '../../provider/dashboard_provider.dart';
import '../../provider/search_provider.dart';
import '../../routes/app_routes.dart';
import '../../widget/product_card.dart';
import '../cart/cart_screen.dart';
import '../favorite/favorite_screen.dart';
import '../profile/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  /// Controller
  final DashboardController controller = DashboardController();
  final TextEditingController searchController = TextEditingController();

  String searchText = "";

  /// Selected Category
  // String selectedCategory = "All";

  final List<Widget> pages = [
    DashboardScreen(),

    CartScreen(),

    // FavoriteScreen(),
    EmptyFavoriteScreen(),

    const ProfileScreen(),
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Colors.grey.shade100,
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                // const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.grid_view_rounded,   size: 18,),
                    ),

                    Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.notifications_none,   size: 18,),
                    ),
                  ],
                ),

                SizedBox(height: 10,),
                /// Search Bar
                // TextField(
                //   decoration: InputDecoration(
                //     hintText: "Search Products",
                //     prefixIcon: const Icon(Icons.search),
                //     filled: true,
                //     fillColor: Colors.white,
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(15),
                //       borderSide: BorderSide.none,
                //     ),
                //   ),
                // ),

                // TextField(
                //   onChanged: (value) {
                //     context.read<SearchProvider>().changeSearch(value);
                //   },
                //
                //   decoration: InputDecoration(
                //     hintText: "Search Products",
                //     prefixIcon: const Icon(Icons.search),
                //     filled: true,
                //     fillColor: Colors.white,
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(15),
                //       borderSide: BorderSide.none,
                //     ),
                //   ),
                // ),
                TextField(
                  onChanged: (value) {
                    context.read<SearchProvider>().changeSearch(value);
                  },

                  decoration: InputDecoration(
                    hintText: "Search...",
                    hintStyle: const TextStyle(color: Colors.grey, fontSize: 18),

                    prefixIcon: const Icon(
                      Icons.search,
                      size: 20,
                      color: Colors.black54,
                    ),

                    suffixIcon: const Padding(
                      padding: EdgeInsets.all(15),
                      child: Icon(Icons.tune, color: Colors.black54),
                    ),

                    filled: true,
                    fillColor: const Color(0xFFF2F2F2),

                    contentPadding: const EdgeInsets.symmetric(vertical: 5),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  height: 180,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade500, width: 1),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 16,
                    ),

                    child: Row(
                      children: [
                        /// Left
                        Expanded(
                          flex: 5,

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              const Text(
                                "Super Sale\nDiscount",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  height: 1.15,
                                ),
                              ),

                              const SizedBox(height: 8),

                              RichText(
                                text: const TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Up to ",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),

                                    TextSpan(
                                      text: "50%",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              SizedBox(
                                width: 90,
                                height: 30,

                                child: ElevatedButton(
                                  onPressed: () {},

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                  ),

                                  child: const Text(
                                    "Shop Now",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// Image
                        Expanded(
                          flex: 6,

                          child: Align(
                            alignment: Alignment.centerRight,

                            child: Image.asset(
                              "assets/images/slider.png",
                              height: 150,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 13),

                /// Part 2
                FutureBuilder(
                  future: controller.getCategories(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const SizedBox();
                    }

                    final categories = snapshot.data!;

                    return SizedBox(
                      height: 90,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length + 1,

                        itemBuilder: (context, index) {
                          final provider = context.watch<DashboardProvider>();

                          String title = "All";
                          IconData icon = Icons.category;

                          if (index != 0) {
                            title = categories[index - 1].name;

                            if (title == "electronics") {
                              icon = Icons.headphones;
                            } else if (title == "jewelery") {
                              icon = Icons.diamond_outlined;
                            } else if (title == "men's clothing") {
                              icon = Icons.checkroom;
                            } else if (title == "women's clothing") {
                              icon = Icons.shopping_bag;
                            }
                          }

                          bool isSelected = provider.selectedCategory == title;

                          return GestureDetector(
                            onTap: () {
                              context.read<DashboardProvider>().changeCategory(
                                title,
                              );
                            },

                            child: Container(
                              width: 80,
                              margin: const EdgeInsets.only(right: 12),

                              child: Column(
                                children: [
                                  Container(
                                    height: 55,
                                    width: 55,

                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Colors.orange.shade100
                                          : Colors.white,

                                      shape: BoxShape.circle,

                                      border: Border.all(
                                        color: isSelected
                                            ? Colors.orange
                                            : Colors.grey.shade300,

                                        width: 2,
                                      ),
                                    ),

                                    child: Icon(
                                      icon,
                                      color: isSelected
                                          ? Colors.orange
                                          : Colors.black,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    title,

                                    maxLines: 1,

                                    overflow: TextOverflow.ellipsis,

                                    textAlign: TextAlign.center,

                                    style: TextStyle(
                                      fontSize: 11,

                                      fontWeight: FontWeight.w600,

                                      color: isSelected
                                          ? Colors.orange
                                          : Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),

                // const SizedBox(height: 5),

                /// Heading
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Special For You",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),

                    TextButton(onPressed: () {}, child: const Text("See All")),
                  ],
                ),

                // const SizedBox(height: 10),
                Consumer2<DashboardProvider, SearchProvider>(
                  builder: (context, dashboardProvider, searchProvider, child) {
                    return FutureBuilder(
                      future: searchProvider.search.isNotEmpty
                          ? controller.searchProducts(searchProvider.search)
                          : dashboardProvider.selectedCategory == "All"
                          ? controller.getAllProducts()
                          : controller.getProductsByCategory(
                              dashboardProvider.selectedCategory,
                            ),

                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const Center(child: Text("No Products"));
                        }

                        final products = snapshot.data!;

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: products.length,

                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,

                                crossAxisSpacing: 12,

                                mainAxisSpacing: 12,

                                childAspectRatio: .74,
                              ),

                          itemBuilder: (context, index) {
                            return ProductCard(
                              title: products[index].title,

                              image: products[index].image,

                              price: products[index].price,

                              onTap: () {
                                Navigator.pushNamed(
                                  context,

                                  AppRoutes.productDetail,

                                  arguments: products[index].id,
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
