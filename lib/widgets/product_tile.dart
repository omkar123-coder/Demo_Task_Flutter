import 'package:flutter/material.dart';

import '../model/product_model.dart';

class ProductTile extends StatelessWidget {

  final ProductModel product;

  const ProductTile({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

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
  }
}