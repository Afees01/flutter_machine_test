import 'package:flutter/material.dart';
import 'package:flutter_machine_test/model/product.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key, this.product});
  final Product? product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              product?.title ?? 'Unknown Product',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(children: [
              Image.network(product?.imageUrl ?? '',
                  height: 150, fit: BoxFit.cover),
              SizedBox(width: 50),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$${product?.price.toStringAsFixed(2) ?? '0.00'}',
                    style: TextStyle(fontSize: 16, color: Colors.green),
                  ),
                  Text(
                    'Rating: ${product?.rating ?? 0}',
                    style: TextStyle(fontSize: 14, color: Colors.orange),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 16,
                        // fill:
                        //     product != null && product!.rating >= 1 ? 1.0 : 0.0,
                        // grade: product != null ? (product!.rating % 1) : 0.0,
                      ),
                    ],
                  ),
                ],
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
