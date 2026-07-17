// import 'package:flutter/material.dart';
//
// class ProductCard extends StatelessWidget {
//
//   final String title;
//   final String image;
//   final double price;
//   final VoidCallback onTap;
//
//   const ProductCard({
//     super.key,
//     required this.title,
//     required this.image,
//     required this.price,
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
//           borderRadius:
//           BorderRadius.circular(15),
//         ),
//
//         child: Padding(
//
//           padding: const EdgeInsets.all(10),
//
//           child: Column(
//
//             children: [
//
//               Expanded(
//
//                 child: Image.network(
//                   image,
//                   fit: BoxFit.contain,
//                 ),
//
//               ),
//
//               const SizedBox(height: 10),
//
//               Text(
//
//                 title,
//
//                 maxLines: 2,
//
//                 overflow:
//                 TextOverflow.ellipsis,
//
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//
//               ),
//
//               const SizedBox(height: 8),
//
//               Text(
//
//                 "\$${price.toStringAsFixed(2)}",
//
//                 style: const TextStyle(
//                   color: Colors.deepPurple,
//                   fontWeight: FontWeight.bold,
//                 ),
//
//               ),
//
//             ],
//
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





// import 'package:flutter/material.dart';
//
// class ProductCard extends StatelessWidget {
//   final String title;
//   final String image;
//   final double price;
//   final VoidCallback onTap;
//
//   const ProductCard({
//     super.key,
//     required this.title,
//     required this.image,
//     required this.price,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(
//           horizontal: 12,
//           vertical: 8,
//         ),
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.shade300,
//               blurRadius: 5,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//
//             // Product Image
//             Container(
//               height: 80,
//               width: 80,
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Image.network(
//                 image,
//                 fit: BoxFit.contain,
//               ),
//             ),
//
//             const SizedBox(width: 12),
//
//             // Product Details
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   Text(
//                     title,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 8),
//
//                   Text(
//                     "\$${price.toStringAsFixed(2)}",
//                     style: const TextStyle(
//                       color: Colors.deepPurple,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   const Row(
//                     children: [
//                       Icon(
//                         Icons.star,
//                         color: Colors.orange,
//                         size: 18,
//                       ),
//                       SizedBox(width: 4),
//                       Text(
//                         "4.5",
//                         style: TextStyle(
//                           color: Colors.grey,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Favourite Icon
//             IconButton(
//               onPressed: () {},
//               icon: const Icon(
//                 Icons.favorite_border,
//                 color: Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final String image;
  final double price;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.title,
    required this.image,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // return InkWell(
    //   onTap: onTap,
    //
    //   borderRadius: BorderRadius.circular(15),
    //
    //   child: Container(
    //     decoration: BoxDecoration(
    //       //color: const Color(0xffF5F5F5),
    //       // color: Color(0xffE0E0E0),
    //       color: Color(0xffE0E0E0),
    //       borderRadius: BorderRadius.circular(15),
    //     ),
    //
    //     child: Padding(
    //       padding: const EdgeInsets.all(10),
    //
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //
    //         children: [
    //
    //           /// Favourite Button
    //           Align(
    //             alignment: Alignment.topRight,
    //
    //             child: Container(
    //               padding: const EdgeInsets.all(6),
    //
    //               decoration: const BoxDecoration(
    //                 color: Color(0xffFF9800),
    //                 borderRadius: BorderRadius.only(
    //                   topRight: Radius.circular(15),
    //                   bottomLeft: Radius.circular(15),
    //                 ),
    //               ),
    //
    //               child: const Icon(
    //                 Icons.favorite_border,
    //                 color: Colors.white,
    //                 size: 18,
    //               ),
    //             ),
    //           ),
    //
    //           /// Image
    //           Expanded(
    //             child: Center(
    //               child: Image.network(
    //                 image,
    //                 fit: BoxFit.contain,
    //               ),
    //             ),
    //           ),
    //
    //           const SizedBox(height: 8),
    //
    //           /// Title
    //           Text(
    //             title,
    //             maxLines: 2,
    //             overflow: TextOverflow.ellipsis,
    //             style: const TextStyle(
    //               fontWeight: FontWeight.bold,
    //               fontSize: 15,
    //             ),
    //           ),
    //
    //           const SizedBox(height: 8),
    //
    //           /// Price + Color Dots
    //           Row(
    //             children: [
    //
    //               Expanded(
    //                 child: Text(
    //                   "\$${price.toStringAsFixed(2)}",
    //                   overflow: TextOverflow.ellipsis,
    //                   style: const TextStyle(
    //                     fontWeight: FontWeight.bold,
    //                     fontSize: 18,
    //                   ),
    //                 ),
    //               ),
    //
    //               Row(
    //                 mainAxisSize: MainAxisSize.min,
    //                 children: const [
    //
    //                   CircleAvatar(
    //                     radius: 4,
    //                     backgroundColor: Colors.black,
    //                   ),
    //
    //                   SizedBox(width: 3),
    //
    //                   CircleAvatar(
    //                     radius: 4,
    //                     backgroundColor: Colors.grey,
    //                   ),
    //
    //                   SizedBox(width: 3),
    //
    //                   CircleAvatar(
    //                     radius: 4,
    //                     backgroundColor: Colors.orange,
    //                   ),
    //
    //                   SizedBox(width: 3),
    //
    //                   CircleAvatar(
    //                     radius: 4,
    //                     backgroundColor: Colors.blue,
    //                   ),
    //
    //                 ],
    //               ),
    //
    //             ],
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );


    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),

      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xffE0E0E0),
          borderRadius: BorderRadius.circular(15),
        ),

        child: Column(
          children: [

            /// Favourite Button Padding
            Align(
              alignment: Alignment.topRight,

              child: Container(
                padding: const EdgeInsets.all(6),

                decoration: const BoxDecoration(
                  color: Color(0xffFF9800),

                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                ),

                child: const Icon(
                  Icons.favorite_border,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),

            /// Remaining Content Padding
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    /// Image
                    Expanded(
                      child: Center(
                        child: Image.network(
                          image,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// Title
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// Price + Colors
                    Row(
                      children: [

                        Expanded(
                          child: Text(
                            "\$${price.toStringAsFixed(2)}",
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [

                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.black,
                            ),

                            SizedBox(width: 3),

                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.grey,
                            ),

                            SizedBox(width: 3),

                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.orange,
                            ),

                            SizedBox(width: 3),

                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.blue,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}