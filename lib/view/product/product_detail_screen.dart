// import 'package:flutter/material.dart';
//
// import '../../ model/product_model.dart';
// import '../../controller/cart_controller.dart';
// import '../../controller/product_controller.dart';
// import '../../routes/app_routes.dart';
//
// class ProductDetailScreen extends StatelessWidget {
//   ProductDetailScreen({super.key});
//
//   final ProductController controller = ProductController();
//
//   @override
//   Widget build(BuildContext context) {
//     final int id = ModalRoute.of(context)!.settings.arguments as int;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       appBar: AppBar(
//         title: Text("Product Details"),
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: EdgeInsets.only(right: 15),
//             child: Icon(Icons.favorite_border),
//           ),
//         ],
//       ),
//
//       body: FutureBuilder<ProductModel>(
//         future: controller.getProductDetail(id),
//
//         builder: (context, snapshot) {
//           // Loading
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return  Center(child: CircularProgressIndicator());
//           }
//
//           // Error
//           if (snapshot.hasError) {
//             return  Center(child: Text("Something went wrong"));
//           }
//
//           // No Data
//           if (!snapshot.hasData) {
//             return  Center(child: Text("No Product Found"));
//           }
//
//           ProductModel product = snapshot.data!;
//
//           return SingleChildScrollView(
//             padding:  EdgeInsets.all(20),
//
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//
//               children: [
//                 /// Product Image
//                 Center(
//                   child: Container(
//                     height: 250,
//                     width: 250,
//                     padding:  EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade100,
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Image.network(product.image, fit: BoxFit.contain),
//                   ),
//                 ),
//
//                  SizedBox(height: 25),
//
//                 /// Product Name
//                 Text(
//                   product.title,
//                   style:  TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   maxLines: 1,
//                 ),
//
//                  SizedBox(height: 15),
//
//                 /// Price
//                 Text(
//                   "\$${product.price}",
//                   style:  TextStyle(
//                     fontSize: 28,
//                     color: Colors.deepPurple,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//
//                  SizedBox(height: 12),
//
//                 /// Rating
//                 Row(
//                   children: [
//                      Icon(Icons.star, color: Colors.orange),
//
//                      SizedBox(width: 5),
//
//                     Text(
//                       product.rating.toString(),
//                       style:  TextStyle(fontWeight: FontWeight.bold),
//                     ),
//
//                      SizedBox(width: 8),
//
//                     Text(
//                       "(${product.ratingCount} Reviews)",
//                       style:  TextStyle(color: Colors.grey),
//                     ),
//                   ],
//                 ),
//
//                  SizedBox(height: 20),
//
//                 /// Description Title
//                  Text(
//                   "Description",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//
//                  SizedBox(height: 10),
//
//                 /// Description
//                 Text(
//                   product.description,
//                   style:  TextStyle(
//                     fontSize: 15,
//                     color: Colors.black87,
//                     height: 1.5,
//                   ),
//                   maxLines: 3,
//                 ),
//
//                  SizedBox(height: 20),
//
//                 /// Stock
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                      Text(
//                       "Availability",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     Text(
//                       "In Stock",
//                       style: TextStyle(
//                         color: Colors.green.shade700,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                  SizedBox(height: 25),
//
//                 /// Quantity
//                  Text(
//                   "Quantity",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//
//                  SizedBox(height: 35),
//
//                 Row(
//                   children: [
//                     /// Wishlist Button
//                     Expanded(
//                       child: OutlinedButton.icon(
//                         onPressed: () {},
//
//                         icon:  Icon(
//                           Icons.favorite_border,
//                           color: Colors.deepPurple,
//                         ),
//
//                         label:  Text(
//                           "Wishlist",
//                           style: TextStyle(color: Colors.deepPurple),
//                         ),
//
//                         style: OutlinedButton.styleFrom(
//                           padding:  EdgeInsets.symmetric(vertical: 15),
//
//                           side:  BorderSide(color: Colors.deepPurple),
//
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                       ),
//                     ),
//
//                      SizedBox(width: 15),
//
//                     /// Add To Cart Button
//                     Expanded(
//                       child: ElevatedButton.icon(
//                         // onPressed: () {
//                         //
//                         //   CartController().addToCart(product);
//                         //
//                         //
//                         //   ScaffoldMessenger.of(context).showSnackBar(
//                         //
//                         //     const SnackBar(
//                         //
//                         //       content: Text(
//                         //         "Product Added Successfully",
//                         //       ),
//                         //
//                         //     ),
//                         //
//                         //   );
//                         //
//                         // },
//                         onPressed: () {
//                           CartController().addToCart(product);
//
//                           Navigator.pushNamed(context, AppRoutes.cart);
//                         },
//                         icon:  Icon(
//                           Icons.shopping_cart,
//                           color: Colors.white,
//                         ),
//
//                         label:  Text("Add To Cart"),
//
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.deepPurple,
//
//                           foregroundColor: Colors.white,
//
//                           padding:  EdgeInsets.symmetric(vertical: 15),
//
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                  SizedBox(height: 12),
//
//                 Row(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade300),
//
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//
//                       child: Row(
//                         children: [
//                           IconButton(
//                             onPressed: () {},
//
//                             icon:  Icon(Icons.remove),
//                           ),
//
//                            Text(
//                             "1",
//
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//
//                           IconButton(
//                             onPressed: () {},
//
//                             icon:  Icon(Icons.add),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// run

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../ model/product_model.dart';
// import '../../controller/cart_controller.dart';
// import '../../controller/product_controller.dart';
// import '../../provider/cart_provider.dart';
// import '../../provider/quantity_provider.dart';
// import '../../routes/app_routes.dart';
//
// class ProductDetailScreen extends StatefulWidget {
//  const ProductDetailScreen({super.key});
//
//   @override
//   State<ProductDetailScreen> createState() => _ProductDetailScreenState();
// }
//
// class _ProductDetailScreenState extends State<ProductDetailScreen> {
//   final ProductController controller = ProductController();
//   int selectedTab = 0;
//   @override
//   Widget build(BuildContext context) {
//     final int id = ModalRoute.of(context)!.settings.arguments as int;
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       body: FutureBuilder<ProductModel>(
//         future: controller.getProductDetail(id),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }
//
//           if (!snapshot.hasData) {
//             return Center(child: Text("No Product Found"));
//           }
//
//           final ProductModel product = snapshot.data!;
//
//           return SafeArea(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   /// Top Image Section
//                   Container(
//                     width: double.infinity,
//                     height: 340,
//                     color: Colors.grey.shade200,
//
//                     child: Column(
//                       children: [
//                         SizedBox(height: 6),
//
//                         /// Top Buttons
//                         Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 15),
//
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//
//                             children: [
//                               CircleAvatar(
//                                 backgroundColor: Colors.white,
//
//                                 child: IconButton(
//                                   onPressed: () {
//                                     Navigator.pop(context);
//                                   },
//
//                                   icon: Icon(Icons.arrow_back),
//                                 ),
//                               ),
//
//                               Row(
//                                 children: [
//                                   CircleAvatar(
//                                     backgroundColor: Colors.white,
//
//                                     child: IconButton(
//                                       onPressed: () {},
//
//                                       icon: Icon(Icons.share),
//                                     ),
//                                   ),
//
//                                   SizedBox(width: 10),
//
//                                   CircleAvatar(
//                                     backgroundColor: Colors.white,
//
//                                     child: IconButton(
//                                       onPressed: () {},
//
//                                       icon: Icon(Icons.favorite_border),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         SizedBox(height: 12),
//
//                         /// Product Image
//                         SizedBox(
//                           height: 220,
//
//                           child: Image.network(
//                             product.image,
//                             fit: BoxFit.contain,
//                           ),
//                         ),
//
//                         SizedBox(height: 30),
//
//                         /// Indicator
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//
//                           children: [
//                             Container(
//                               height: 10,
//                               width: 10,
//
//                               decoration: BoxDecoration(
//                                 color: Colors.orange,
//                                 shape: BoxShape.circle,
//                               ),
//                             ),
//
//                             SizedBox(width: 8),
//
//                             CircleAvatar(
//                               radius: 5,
//                               backgroundColor: Colors.grey,
//                             ),
//                             SizedBox(width: 8),
//
//                             CircleAvatar(
//                               radius: 5,
//                               backgroundColor: Colors.grey,
//                             ),
//                             SizedBox(width: 8),
//
//                             CircleAvatar(
//                               radius: 5,
//                               backgroundColor: Colors.grey,
//                             ),
//                             SizedBox(width: 8),
//
//                             CircleAvatar(
//                               radius: 5,
//                               backgroundColor: Colors.grey,
//                             ),
//                           ],
//                         ),
//
//                         SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//
//                   Padding(
//                     padding: EdgeInsets.all(20),
//
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//
//                       children: [
//                         /// Product Name
//                         Text(
//                           product.title,
//                           style: const TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//
//                         const SizedBox(height: 15),
//
//                         /// Price & Seller
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               "\$${product.price}",
//                               style: const TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//
//                             const Text(
//                               "Seller : Syed Noman",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 15),
//
//                         /// Rating
//                         Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12,
//                                 vertical: 6,
//                               ),
//
//                               decoration: BoxDecoration(
//                                 color: Colors.orange,
//                                 borderRadius: BorderRadius.circular(25),
//                               ),
//
//                               child: Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.star,
//                                     color: Colors.white,
//                                     size: 18,
//                                   ),
//
//                                   const SizedBox(width: 5),
//
//                                   Text(
//                                     product.rating.toString(),
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//
//                             const SizedBox(width: 10),
//
//                             Text(
//                               "(${product.ratingCount} Review)",
//                               style: const TextStyle(fontSize: 16),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 14),
//
//                         /// Color
//                         const Text(
//                           "Color",
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//
//                         const SizedBox(height: 13),
//
//                         Row(
//                           children: [
//                             CircleAvatar(
//                               radius: 15,
//                               backgroundColor: Colors.grey,
//
//                               child: CircleAvatar(
//                                 radius: 15,
//                                 backgroundColor: Colors.white,
//
//                                 child: CircleAvatar(
//                                   radius: 15,
//                                   backgroundColor: Colors.grey,
//                                 ),
//                               ),
//                             ),
//
//                             const SizedBox(width: 15),
//
//                             const CircleAvatar(
//                               radius: 15,
//                               backgroundColor: Colors.pink,
//                             ),
//
//                             const SizedBox(width: 15),
//
//                             const CircleAvatar(
//                               radius: 15,
//                               backgroundColor: Colors.orange,
//                             ),
//
//                             const SizedBox(width: 15),
//
//                             const CircleAvatar(
//                               radius: 15,
//                               backgroundColor: Colors.blue,
//                             ),
//
//                             const SizedBox(width: 15),
//
//                             const CircleAvatar(
//                               radius: 15,
//                               backgroundColor: Colors.grey,
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         /// Tabs
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 6,
//                               ),
//
//                               decoration: BoxDecoration(
//                                 color: Colors.orange,
//                                 borderRadius: BorderRadius.circular(35),
//                               ),
//
//                               child: const Text(
//                                 "Description",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//
//                             const Text(
//                               "Specification",
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//
//                             const Text(
//                               "Reviews",
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 30),
//
//                         /// Description
//                         Text(
//                           product.description,
//                           style: const TextStyle(
//                             fontSize: 17,
//                             height: 1.6,
//                             color: Colors.black87,
//                           ),
//                         ),
//
//                         const SizedBox(height: 30),
//
//                         /// Quantity
//                         const Text(
//                           "Quantity",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//
//                         const SizedBox(height: 15),
//
//                         Row(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.grey.shade300),
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//
//                               child:
//                                   // Row(
//                                   //   children: [
//                                   //     IconButton(
//                                   //       onPressed: () {},
//                                   //       icon: const Icon(Icons.remove),
//                                   //     ),
//                                   //
//                                   //     const Text(
//                                   //       "1",
//                                   //       style: TextStyle(
//                                   //         fontSize: 18,
//                                   //         fontWeight: FontWeight.bold,
//                                   //       ),
//                                   //     ),
//                                   //
//                                   //     IconButton(
//                                   //       onPressed: () {},
//                                   //       icon: const Icon(Icons.add),
//                                   //     ),
//                                   //
//                                   //   ],
//                                   // ),
//                                   Consumer<QuantityProvider>(
//                                     builder: (context, provider, child) {
//                                       return Row(
//                                         children: [
//                                           Container(
//                                             decoration: BoxDecoration(
//                                               border: Border.all(
//                                                 color: Colors.grey.shade300,
//                                               ),
//                                               borderRadius:
//                                                   BorderRadius.circular(10),
//                                             ),
//
//                                             child: Row(
//                                               children: [
//                                                 IconButton(
//                                                   onPressed: () {
//                                                     //  provider.decrement();
//
//                                                     provider.decrement(
//                                                       product.id,
//                                                     );
//                                                   },
//
//                                                   icon: const Icon(
//                                                     Icons.remove,
//                                                   ),
//                                                 ),
//
//                                                 Text(
//                                                   // provider.quantity.toString(),
//                                                   provider
//                                                       .getQuantity(product.id)
//                                                       .toString(),
//                                                   style: const TextStyle(
//                                                     fontSize: 18,
//                                                     fontWeight: FontWeight.bold,
//                                                   ),
//                                                 ),
//
//                                                 IconButton(
//                                                   onPressed: () {
//                                                     // provider.increment();
//
//                                                     provider.increment(
//                                                       product.id,
//                                                     );
//                                                   },
//
//                                                   icon: const Icon(Icons.add),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       );
//                                     },
//                                   ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 35),
//
//                         /// Buttons
//                         Row(
//                           children: [
//                             Expanded(
//                               child: OutlinedButton.icon(
//                                 onPressed: () {},
//
//                                 icon: const Icon(
//                                   Icons.favorite_border,
//                                   color: Colors.orange,
//                                 ),
//
//                                 label: const Text(
//                                   "Wishlist",
//                                   style: TextStyle(color: Colors.orange),
//                                 ),
//
//                                 style: OutlinedButton.styleFrom(
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 14,
//                                   ),
//
//                                   side: const BorderSide(color: Colors.orange),
//
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                 ),
//                               ),
//                             ),
//
//                             const SizedBox(width: 15),
//
//                             Expanded(
//                               child: ElevatedButton.icon(
//                                 // onPressed: () {
//                                 //   bool added = CartController().addToCart(
//                                 //     product,
//                                 //     context
//                                 //         .read<QuantityProvider>()
//                                 //         .getQuantity(product.id),
//                                 //   );
//                                 //   print(
//                                 //     "Cart Items : ${CartController.cartItems.length}",
//                                 //   );
//                                 //   if (added) {
//                                 //     CartController().addToCart(
//                                 //       product,
//                                 //       context
//                                 //           .read<QuantityProvider>()
//                                 //           .getQuantity(product.id),
//                                 //     );
//                                 //
//                                 //     context.read<CartProvider>().refresh();
//                                 //
//                                 //     context.read<QuantityProvider>().reset(
//                                 //       product.id,
//                                 //     );
//                                 //
//                                 //     Navigator.pushNamed(
//                                 //       context,
//                                 //       AppRoutes.cart,
//                                 //     );
//                                 //   } else {
//                                 //     ScaffoldMessenger.of(context).showSnackBar(
//                                 //       const SnackBar(
//                                 //         content: Text(
//                                 //           "Product already added to cart",
//                                 //         ),
//                                 //       ),
//                                 //     );
//                                 //   }
//                                 // },
//
//                                 onPressed: () {
//
//                                   bool added = CartController().addToCart(
//                                     product,
//                                     context.read<QuantityProvider>().getQuantity(product.id),
//                                   );
//
//                                   if (added) {
//
//                                     context.read<CartProvider>().refresh();
//
//                                     context.read<QuantityProvider>().reset(product.id);
//
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                         content: Text(
//                                           "Product added to cart",
//                                           style: TextStyle(color: Colors.white),
//                                         ),
//                                         backgroundColor: Colors.green,
//                                       ),
//                                     );
//
//                                   } else {
//
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                         content: Text(
//                                           "Product already added to cart",
//                                           style: TextStyle(color: Colors.white),
//                                         ),
//                                         backgroundColor: Colors.red,
//                                       ),
//                                     );
//
//                                   }
//
//                                 },
//                                 icon: const Icon(Icons.shopping_cart),
//
//                                 label: const Text("Add To Cart"),
//
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.orange,
//
//                                   foregroundColor: Colors.white,
//
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 14,
//                                   ),
//
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 30),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../ model/product_model.dart';
import '../../controller/cart_controller.dart';
import '../../controller/favorite_controller.dart';
import '../../controller/product_controller.dart';
import '../../provider/cart_provider.dart';
import '../../provider/favorite_provider.dart';
import '../../provider/product_tab_provider.dart';
import '../../provider/quantity_provider.dart';
import '../../routes/app_routes.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Widget _tabButton(String title, int index) {
    return Consumer<ProductTabProvider>(
      builder: (context, provider, child) {
        bool selected = provider.selectedTab == index;

        return GestureDetector(
          onTap: () {
            provider.changeTab(index);
          },

          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),

            decoration: BoxDecoration(
              color: selected ? Colors.orange : Colors.transparent,
              borderRadius: BorderRadius.circular(15),
            ),

            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: selected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  final ProductController controller = ProductController();
  final FavoriteController favoriteController = FavoriteController();

  @override
  Widget build(BuildContext context) {
    final int id = ModalRoute.of(context)!.settings.arguments as int;
    return Scaffold(
      backgroundColor: Colors.white,

      body: FutureBuilder<ProductModel>(
        future: controller.getProductDetail(id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return Center(child: Text("No Product Found"));
          }

          final ProductModel product = snapshot.data!;

          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  /// Top Image Section
                  Container(
                    width: double.infinity,
                    height: 340,
                    color: Colors.grey.shade200,

                    child: Column(
                      children: [
                        SizedBox(height: 6),

                        /// Top Buttons
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.white,

                                child: IconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },

                                  icon: Icon(Icons.arrow_back),
                                ),
                              ),

                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: Colors.white,

                                    child: IconButton(
                                      onPressed: () {},

                                      icon: Icon(Icons.share),
                                    ),
                                  ),

                                  SizedBox(width: 10),


                                  Consumer<FavoriteProvider>(
                                    builder: (context, provider, child) {

                                      bool isFav = FavoriteController.isFavorite(product.id);

                                      return CircleAvatar(
                                        backgroundColor: Colors.white,

                                        child: IconButton(

                                          onPressed: () async {
                                            if (!isFav) {
                                              await FavoriteController.addFavorite(product);

                                              print(FavoriteController.favoriteItems.length);

                                              context.read<FavoriteProvider>().refresh();

                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                  content: Text("Added to Favorite"),
                                                  backgroundColor: Colors.green,
                                                ),
                                              );
                                            }
                                          },

                                          icon: Icon(
                                            isFav
                                                ? Icons.favorite
                                                : Icons.favorite_border,

                                            color: isFav
                                                ? Colors.orange
                                                : Colors.black,
                                          ),
                                        ),
                                      );

                                    },
                                  ),
                                  // Consumer<FavoriteProvider>(
                                  //   builder: (context, provider, child) {
                                  //     bool isFav =
                                  //         FavoriteController.isFavorite(
                                  //           product.id,
                                  //         );
                                  //
                                  //     return CircleAvatar(
                                  //       backgroundColor: Colors.white,
                                  //
                                  //       child: IconButton(
                                  //         onPressed: () async {
                                  //           if (!isFav) {
                                  //             await FavoriteController.addFavorite(
                                  //               product,
                                  //             );
                                  //
                                  //             context
                                  //                 .read<FavoriteProvider>()
                                  //                 .refresh();
                                  //           }
                                  //         },
                                  //
                                  //         icon: Icon(
                                  //           isFav
                                  //               ? Icons.favorite
                                  //               : Icons.favorite_border,
                                  //
                                  //           color: isFav
                                  //               ? Colors.orange
                                  //               : Colors.black,
                                  //         ),
                                  //       ),
                                  //     );
                                  //   },
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 12),

                        /// Product Image
                        SizedBox(
                          height: 220,

                          child: Image.network(
                            product.image,
                            fit: BoxFit.contain,
                          ),
                        ),

                        SizedBox(height: 30),

                        /// Indicator
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Container(
                              height: 10,
                              width: 10,

                              decoration: BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle,
                              ),
                            ),

                            SizedBox(width: 8),

                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.grey,
                            ),
                            SizedBox(width: 8),

                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.grey,
                            ),
                            SizedBox(width: 8),

                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.grey,
                            ),
                            SizedBox(width: 8),

                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.grey,
                            ),
                          ],
                        ),

                        SizedBox(height: 20),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(20),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        /// Product Name
                        Text(
                          product.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 15),

                        /// Price & Seller
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "\$${product.price}",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const Text(
                              "Seller : Syed Noman",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        /// Rating
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(25),
                              ),

                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.white,
                                    size: 18,
                                  ),

                                  const SizedBox(width: 5),

                                  Text(
                                    product.rating.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 10),

                            Text(
                              "(${product.ratingCount} Review)",
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        /// Color
                        const Text(
                          "Color",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 13),

                        Row(
                          children: [
                            CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.grey,

                              child: CircleAvatar(
                                radius: 15,
                                backgroundColor: Colors.white,

                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.grey,
                                ),
                              ),
                            ),

                            const SizedBox(width: 15),

                            const CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.pink,
                            ),

                            const SizedBox(width: 15),

                            const CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.orange,
                            ),

                            const SizedBox(width: 15),

                            const CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.blue,
                            ),

                            const SizedBox(width: 15),

                            const CircleAvatar(
                              radius: 15,
                              backgroundColor: Colors.grey,
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// Tabs
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _tabButton("Description", 0),

                            _tabButton("Specification", 1),

                            _tabButton("Reviews", 2),
                          ],
                        ),

                        const SizedBox(height: 25),

                        /// Description
                        Consumer<ProductTabProvider>(
                          builder: (context, provider, child) {
                            if (provider.selectedTab == 0) {
                              return Text(
                                product.description,
                                style: const TextStyle(
                                  fontSize: 17,
                                  height: 1.6,
                                ),
                              );
                            }

                            if (provider.selectedTab == 1) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  children: [
                                    ListTile(
                                      leading: const Icon(
                                        Icons.category,
                                        color: Colors.orange,
                                      ),
                                      title: const Text("Category"),
                                      subtitle: Text(product.category),
                                    ),

                                    const Divider(),

                                    ListTile(
                                      leading: const Icon(
                                        Icons.attach_money,
                                        color: Colors.orange,
                                      ),
                                      title: const Text("Price"),
                                      subtitle: Text("\$${product.price}"),
                                    ),

                                    const Divider(),

                                    ListTile(
                                      leading: const Icon(
                                        Icons.confirmation_number,
                                        color: Colors.orange,
                                      ),
                                      title: const Text("Product ID"),
                                      subtitle: Text(product.id.toString()),
                                    ),
                                  ],
                                ),
                              );
                            }

                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        product.rating.toString(),
                                        style: const TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                      ),
                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                      ),
                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                      ),
                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                      ),
                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 15),

                                  Text(
                                    "${product.ratingCount} Reviews",
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 30),

                        /// Quantity
                        const Text(
                          "Quantity",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(10),
                              ),

                              child:
                                  // Row(
                                  //   children: [
                                  //     IconButton(
                                  //       onPressed: () {},
                                  //       icon: const Icon(Icons.remove),
                                  //     ),
                                  //
                                  //     const Text(
                                  //       "1",
                                  //       style: TextStyle(
                                  //         fontSize: 18,
                                  //         fontWeight: FontWeight.bold,
                                  //       ),
                                  //     ),
                                  //
                                  //     IconButton(
                                  //       onPressed: () {},
                                  //       icon: const Icon(Icons.add),
                                  //     ),
                                  //
                                  //   ],
                                  // ),
                                  Consumer<QuantityProvider>(
                                    builder: (context, provider, child) {
                                      return Row(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey.shade300,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),

                                            child: Row(
                                              children: [
                                                IconButton(
                                                  onPressed: () {
                                                    //  provider.decrement();

                                                    provider.decrement(
                                                      product.id,
                                                    );
                                                  },

                                                  icon: const Icon(
                                                    Icons.remove,
                                                  ),
                                                ),

                                                Text(
                                                  // provider.quantity.toString(),
                                                  provider
                                                      .getQuantity(product.id)
                                                      .toString(),
                                                  style: const TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),

                                                IconButton(
                                                  onPressed: () {
                                                    // provider.increment();

                                                    provider.increment(
                                                      product.id,
                                                    );
                                                  },

                                                  icon: const Icon(Icons.add),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 35),

                        /// Buttons
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {},

                                icon: const Icon(
                                  Icons.favorite_border,
                                  color: Colors.orange,
                                ),

                                label: const Text(
                                  "Wishlist",
                                  style: TextStyle(color: Colors.orange),
                                ),

                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),

                                  side: const BorderSide(color: Colors.orange),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  bool added = CartController().addToCart(
                                    product,
                                    context
                                        .read<QuantityProvider>()
                                        .getQuantity(product.id),
                                  );

                                  if (added) {
                                    context.read<CartProvider>().refresh();

                                    context.read<QuantityProvider>().reset(
                                      product.id,
                                    );

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Product added to cart",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Product already added to cart",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                },
                                icon: const Icon(Icons.shopping_cart),

                                label: const Text("Add To Cart"),

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,

                                  foregroundColor: Colors.white,

                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
