// import 'package:flutter/material.dart';
//
// class ProductListScreen extends StatelessWidget {
//   const ProductListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     final String category =
//     ModalRoute.of(context)!.settings.arguments
//     as String;
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: Text(category),
//       ),
//
//       body: Center(
//
//         child: Text(
//
//           category,
//
//           style: const TextStyle(
//             fontSize: 25,
//           ),
//
//         ),
//
//       ),
//
//     );
//
//   }
// }

import 'package:flutter/material.dart';

import '../../ model/product_model.dart';
import '../../controller/product_controller.dart';
import '../../routes/app_routes.dart';
import '../../widget/product_card.dart';

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  final ProductController controller = ProductController();

  @override
  Widget build(BuildContext context) {
    final String category =
        ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: Text(category.toUpperCase()), centerTitle: true),

      // body:
      //  FutureBuilder(
      //
      //   future: controller.getProducts(category),
      // //    future: controller.getProducts("electronics"),
      //
      //    builder: (context, snapshot) {
      //
      //      // Loading
      //      if (snapshot.connectionState ==
      //          ConnectionState.waiting) {
      //
      //        return const Center(
      //          child: CircularProgressIndicator(),
      //        );
      //
      //      }
      //
      //      // No Data
      //      if (!snapshot.hasData ||
      //          snapshot.data!.isEmpty) {
      //
      //        return const Center(
      //          child: Text("No Products Found"),
      //        );
      //
      //      }
      //
      //      final products = snapshot.data!;
      //
      //      return
      //      //   GridView.builder(
      //      //
      //      //   padding: const EdgeInsets.all(15),
      //      //
      //      //   itemCount: products.length,
      //      //
      //      //   gridDelegate:
      //      //   const SliverGridDelegateWithFixedCrossAxisCount(
      //      //
      //      //     crossAxisCount: 2,
      //      //
      //      //     crossAxisSpacing: 15,
      //      //
      //      //     mainAxisSpacing: 15,
      //      //
      //      //     childAspectRatio: .65,
      //      //
      //      //   ),
      //      //
      //      //   itemBuilder: (context, index) {
      //      //
      //      //     return ProductCard(
      //      //
      //      //       title: products[index].title,
      //      //
      //      //       image: products[index].image,
      //      //
      //      //       price: products[index].price,
      //      //
      //      //       onTap: () {
      //      //
      //      //       },
      //      //
      //      //     );
      //      //
      //      //   },
      //      //
      //      // );
      //
      //       ListView.builder(
      //        padding: const EdgeInsets.symmetric(vertical: 10),
      //        itemCount: products.length,
      //        itemBuilder: (context, index) {
      //          return ProductCard(
      //            title: products[index].title,
      //            image: products[index].image,
      //            price: products[index].price,
      //            onTap: () {
      //              // Product Detail Screen
      //            },
      //          );
      //        },
      //      );
      //    },
      //
      //  ),
      body: FutureBuilder<List<ProductModel>>(
        future: controller.getProducts(category),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No Products Found"));
          }

          final products = snapshot.data!;

          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 10),
            itemCount: products.length,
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
      ),
    );
  }
}
