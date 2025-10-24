import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../model/ProductModel.dart';

class ProductCard extends StatelessWidget {
  final Data product;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const ProductCard({
    super.key,
    required this.product,
    required this.onDelete,
    required this.onEdit,
  });


  @override
  Widget build(BuildContext context) {

    return Card(
      child: Container(
        child: Column(
          children: [
            SizedBox(
              height: 130,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12),), // 🔹 corner radius সেট করো
                child: Image.network(
                  (product.img != null &&
                      (product.img.toString().startsWith('http://') ||
                          product.img.toString().startsWith('https://')))
                      ? product.img.toString()
                      : 'https://placehold.co/150',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.network('https://placehold.co/150', fit: BoxFit.cover),
                ),
              ),
            ),

            Text(
              product.productName.toString(),
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Price: \$${product.unitPrice} | QTY: ${product.qty}',
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),

            SizedBox(height: 5,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.orange.shade300, // হালকা লাল বর্ডার
                      width: 1,
                    ),

                  ),
                  child: IconButton(
                    onPressed: onEdit,
                    icon: Icon(Icons.edit, color: Colors.orange),
                    tooltip: 'Edit',
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.red.shade300, // হালকা লাল বর্ডার
                      width: 1,
                    ),
                  ),
                  child: IconButton(
                    onPressed: onDelete,
                    icon: Icon(Icons.delete, color: Colors.red),
                    tooltip: 'Delete',
                  ),
                ),
              ],
            ),


          ],
        ),
      ),
    );
  }


}