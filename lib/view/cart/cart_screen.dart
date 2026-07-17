import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controller/cart_controller.dart';
import '../../provider/cart_provider.dart';
import 'empty_cart_widget.dart';

class CartScreen extends StatefulWidget {
  CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final CartController controller = CartController();
  final TextEditingController couponController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Cart"), centerTitle: true),

      // body: CartController.cartItems.isEmpty
      //     ? const EmptyCartWidget()
      //     : ListView.builder(
      //   padding: const EdgeInsets.all(15),
      //   itemCount: CartController.cartItems.length,
      //   itemBuilder: (context, index) {
      //     final item = CartController.cartItems[index];
      // body: Consumer<CartProvider>(
      //   builder: (context, provider, child) {
      //     if (CartController.cartItems.isEmpty) {
      //       return const EmptyCartWidget();
      //     }
      //
      //     return ListView.builder(
      //      padding: const EdgeInsets.all(15),
      //      // padding: const EdgeInsets.fromLTRB(15, 15, 15, 270),
      //       itemCount: CartController.cartItems.length,
      //       itemBuilder: (context, index) {
      //         final item = CartController.cartItems[index];
      //
      //         return Card(
      //           margin: EdgeInsets.only(bottom: 15),
      //
      //           elevation: 3,
      //
      //           shape: RoundedRectangleBorder(
      //             borderRadius: BorderRadius.circular(12),
      //           ),
      //
      //           child: Padding(
      //             padding: EdgeInsets.all(10),
      //
      //             child:
      //                 // Row(
      //                 //   children: [
      //                 //     /// Product Image
      //                 //     Image.network(
      //                 //       item.product.image,
      //                 //       width: 80,
      //                 //       height: 80,
      //                 //       fit: BoxFit.contain,
      //                 //     ),
      //                 //
      //                 //     SizedBox(width: 15),
      //                 //
      //                 //     /// Product Details
      //                 //     Expanded(
      //                 //       child: Column(
      //                 //         crossAxisAlignment: CrossAxisAlignment.start,
      //                 //         children: [
      //                 //           Text(
      //                 //             item.product.title,
      //                 //             maxLines: 2,
      //                 //             overflow: TextOverflow.ellipsis,
      //                 //             style: TextStyle(
      //                 //               fontWeight: FontWeight.bold,
      //                 //               fontSize: 16,
      //                 //             ),
      //                 //           ),
      //                 //
      //                 //           SizedBox(height: 8),
      //                 //
      //                 //           Text(
      //                 //             "\$${item.product.price}",
      //                 //             style: TextStyle(
      //                 //               color: Colors.deepPurple,
      //                 //               fontWeight: FontWeight.bold,
      //                 //               fontSize: 18,
      //                 //             ),
      //                 //           ),
      //                 //
      //                 //           SizedBox(height: 8),
      //                 //
      //                 //           Text("Quantity : ${item.quantity}"),
      //                 //         ],
      //                 //       ),
      //                 //     ),
      //                 //   ],
      //                 // ),
      //                 Row(
      //                   children: [
      //                     Image.network(
      //                       item.product.image,
      //                       width: 80,
      //                       height: 80,
      //                       fit: BoxFit.contain,
      //                     ),
      //
      //                     const SizedBox(width: 15),
      //
      //                     Expanded(
      //                       child: Column(
      //                         crossAxisAlignment: CrossAxisAlignment.start,
      //                         children: [
      //                           Text(
      //                             item.product.title,
      //                             maxLines: 2,
      //                             overflow: TextOverflow.ellipsis,
      //                           ),
      //
      //                           const SizedBox(height: 8),
      //
      //                           Text("\$${item.product.price}"),
      //
      //                           const SizedBox(height: 8),
      //
      //                           // Text("Quantity : ${item.quantity}"),
      //                           Container(
      //                             decoration: BoxDecoration(
      //                               border: Border.all(color: Colors.grey),
      //                               borderRadius: BorderRadius.circular(8),
      //                             ),
      //                             child: Row(
      //                               mainAxisSize: MainAxisSize.min,
      //                               children: [
      //                                 IconButton(
      //                                   onPressed: () {
      //                                     setState(() {
      //                                       controller.decrementQuantity(index);
      //                                     });
      //                                   },
      //                                   icon: const Icon(Icons.remove),
      //                                 ),
      //
      //                                 Text(
      //                                   item.quantity.toString(),
      //                                   style: const TextStyle(
      //                                     fontSize: 16,
      //                                     fontWeight: FontWeight.bold,
      //                                   ),
      //                                 ),
      //
      //                                 IconButton(
      //                                   onPressed: () {
      //                                     setState(() {
      //                                       controller.incrementQuantity(index);
      //                                     });
      //                                   },
      //                                   icon: const Icon(Icons.add),
      //                                 ),
      //                               ],
      //                             ),
      //                           ),
      //                         ],
      //                       ),
      //                     ),
      //
      //                     IconButton(
      //                       onPressed: () {
      //                         // setState(() {
      //                         //   controller.removeItem(index);
      //                         // });
      //                         controller.removeItem(index);
      //                         context.read<CartProvider>().refresh();
      //                         controller.incrementQuantity(index);
      //                         context.read<CartProvider>().refresh();
      //                         controller.decrementQuantity(index);
      //                         context.read<CartProvider>().refresh();
      //
      //                       },
      //                       icon: const Icon(
      //                         Icons.delete,
      //                         color: Colors.orange,
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //           ),
      //         );
      //       },
      //     );
      //   },
      // ),
      // bottomNavigationBar: Consumer<CartProvider>(
      //   builder: (context, provider, child) {
      //
      //     if (CartController.cartItems.isEmpty) {
      //       return const SizedBox();
      //     }
      //
      //     return Container(
      //       padding: const EdgeInsets.all(20),
      //
      //       decoration: const BoxDecoration(
      //         color: Colors.white,
      //         borderRadius: BorderRadius.only(
      //           topLeft: Radius.circular(30),
      //           topRight: Radius.circular(30),
      //         ),
      //         boxShadow: [
      //           BoxShadow(
      //             color: Colors.black12,
      //             blurRadius: 15,
      //             offset: Offset(0, -4),
      //           ),
      //         ],
      //       ),
      //
      //
      //       child: Column(
      //         mainAxisSize: MainAxisSize.min,
      //         children: [
      //
      //           TextField(
      //             decoration: InputDecoration(
      //               hintText: "Enter Discount Code",
      //
      //               suffix: Text(
      //                 "Apply",
      //                 style: TextStyle(
      //                   color: Colors.orange,
      //                   fontWeight: FontWeight.bold,
      //                 ),
      //               ),
      //
      //               filled: true,
      //
      //               fillColor: Colors.grey.shade100,
      //
      //               border: OutlineInputBorder(
      //                 borderRadius: BorderRadius.circular(30),
      //                 borderSide: BorderSide.none,
      //               ),
      //             ),
      //           ),
      //
      //           const SizedBox(height: 20),
      //
      //           Row(
      //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //             children: [
      //               const Text("Subtotal"),
      //               Text(
      //                 "\$${controller.getSubtotal().toStringAsFixed(2)}",
      //                 style: const TextStyle(fontWeight: FontWeight.bold),
      //               ),
      //             ],
      //           ),
      //
      //           const SizedBox(height: 10),
      //
      //           Row(
      //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //             children: [
      //               const Text("Discount"),
      //
      //               Text(
      //                 "- \$${controller.getDiscount().toStringAsFixed(2)}",
      //                 style: const TextStyle(
      //                   color: Colors.green,
      //                 ),
      //               ),
      //             ],
      //           ),
      //
      //           const Divider(),
      //
      //           Row(
      //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //             children: [
      //               const Text(
      //                 "Total",
      //                 style: TextStyle(
      //                   fontWeight: FontWeight.bold,
      //                   fontSize: 18,
      //                 ),
      //               ),
      //
      //               Text(
      //                 "\$${controller.getTotal().toStringAsFixed(2)}",
      //                 style: const TextStyle(
      //                   fontWeight: FontWeight.bold,
      //                   fontSize: 20,
      //                 ),
      //               ),
      //             ],
      //           ),
      //
      //           const SizedBox(height: 20),
      //
      //           SizedBox(
      //             width: double.infinity,
      //             height: 55,
      //             child: ElevatedButton(
      //               onPressed: () {},
      //               style: ElevatedButton.styleFrom(
      //                 backgroundColor: Colors.orange,
      //                 foregroundColor: Colors.white,
      //                 shape: RoundedRectangleBorder(
      //                   borderRadius: BorderRadius.circular(30),
      //                 ),
      //               ),
      //               child: const Text("Checkout"),
      //             ),
      //           )
      //         ],
      //       ),
      //     );
      //   },
      // ),
      body: Consumer<CartProvider>(
        builder: (context, provider, child) {
          if (CartController.cartItems.isEmpty) {
            return const EmptyCartWidget();
          }

          return Stack(
            children: [
              ListView.builder(
                padding: const EdgeInsets.fromLTRB(15, 15, 15, 280),

                itemCount: CartController.cartItems.length,

                itemBuilder: (context, index) {
                  final item = CartController.cartItems[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),
                    elevation: 3,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(12),

                      child: Row(
                        children: [
                          Container(
                            height: 80,
                            width: 80,

                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: Image.network(
                              item.product.image,
                              fit: BoxFit.contain,
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.product.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  item.product.category,
                                  style: const TextStyle(color: Colors.grey),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  "\$${item.product.price}",
                                  style: const TextStyle(
                                    color: Colors.orange,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  controller.removeItem(index);
                                  context.read<CartProvider>().refresh();
                                },

                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.orange,
                                  size: 25,
                                ),
                              ),

                              Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),

                                  borderRadius: BorderRadius.circular(30),
                                ),

                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        controller.decrementQuantity(index);
                                        context.read<CartProvider>().refresh();
                                      },

                                      icon: const Icon(Icons.remove),
                                    ),

                                    Text(
                                      item.quantity.toString(),
                                      style: const TextStyle(fontSize: 18),
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        controller.incrementQuantity(index);
                                        context.read<CartProvider>().refresh();
                                      },

                                      icon: const Icon(Icons.add),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              Align(
                alignment: Alignment.bottomCenter,

                child: Container(
                  padding: const EdgeInsets.all(20),

                  decoration: const BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 12,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      TextField(
                        controller: couponController,

                        decoration: InputDecoration(
                          hintText: "Enter Discount Code",

                          suffixIcon: TextButton(
                            onPressed: () {
                              controller.applyCoupon(
                                couponController.text.trim().toUpperCase(),
                              );

                              context.read<CartProvider>().refresh();
                            },

                            child: const Text("Apply"),
                          ),

                          filled: true,

                          fillColor: Colors.grey.shade100,

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          const Text(
                            "Subtotal",
                            style: TextStyle(color: Colors.grey),
                          ),

                          Text(
                            "\$${controller.getSubtotal().toStringAsFixed(2)}",
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          const Text(
                            "Discount",
                            style: TextStyle(color: Colors.grey),
                          ),

                          Text(
                            "-\$${controller.getDiscount().toStringAsFixed(2)}",
                            style: const TextStyle(color: Colors.green),
                          ),
                        ],
                      ),

                      const Divider(),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          const Text(
                            "Total",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "\$${controller.getTotal().toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed: () {},

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,

                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),

                          child: const Text(
                            "Checkout",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
