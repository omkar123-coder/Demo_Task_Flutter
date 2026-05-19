import 'package:demo_task/widgets/product_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/product_controller.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});

  final ProductController controller =
      Get.put(ProductController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Fake Store GetBuilder"),
      ),

      body: GetBuilder<ProductController>(

        builder: (controller) {

          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (controller.products.isEmpty) {
            return const Center(
              child: Text("No Products Found"),
            );
          }

          return ListView.builder(

            itemCount: controller.products.length,

            itemBuilder: (context, index) {

              return ProductTile(
                product: controller.products[index],
              );
            },
          );
        },
      ),
    );
  }
}