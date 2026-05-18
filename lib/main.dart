import 'package:demo_task/controller/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductScreen(),
    );
  }
}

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

              final product =
                  controller.products[index];

              return Card(

                margin: const EdgeInsets.all(10),

                child: ListTile(

                  leading: Image.network(
                    product.image,
                    width: 50,
                    height: 50,
                    fit: BoxFit.contain,
                  ),

                  title: Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  subtitle: Text(
                    '\$${product.price}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                    ),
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