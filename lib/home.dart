import 'package:flutter/material.dart';

import 'widget/ProductCard.dart';
import 'controller/ProductController.dart';

class Curd extends StatefulWidget{
  const Curd({super.key});

  @override
  State<Curd> createState()=>_CurdState();
}

class _CurdState extends State<Curd> {
  ProductController productController = ProductController();

  Future fetchData() async {
    await productController.fetchProduct();
    setState(() {});
  }

  productDialog(
      {String? id,
        String? name,
        String? img,
        int? qty,
        int? uniPrice,
        int? totalPrice,
        required bool isUpdate}) {
    TextEditingController productNameController =
    TextEditingController(text: name);
    TextEditingController productImgController =
    TextEditingController(text: img);
    TextEditingController productQtyController =
    TextEditingController(text: qty != null ? qty.toString() : '');
    TextEditingController productUniPriceController = TextEditingController(
        text: uniPrice != null ? uniPrice.toString() : '');
    TextEditingController productTotalPriceController = TextEditingController(
        text: totalPrice != null ? totalPrice.toString() : '');

    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(isUpdate ? 'Update Product' : 'Add Product'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: productNameController,
                  decoration: InputDecoration(labelText: 'Product name'),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  controller: productImgController,
                  decoration: InputDecoration(labelText: 'Product img'),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  controller: productQtyController,
                  decoration: InputDecoration(labelText: 'Product Quantity'),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  controller: productUniPriceController,
                  decoration:
                  InputDecoration(labelText: 'Product Unit Price'),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  controller: productTotalPriceController,
                  decoration:
                  InputDecoration(labelText: 'Product Total Price'),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel')),
                    ElevatedButton(
                        onPressed: () async {
                          isUpdate
                              ? await productController.updateProduct(
                              id.toString(),
                              productNameController.text,
                              productImgController.text,
                              int.parse(productQtyController.text),
                              int.parse(productUniPriceController.text),
                              int.parse(productTotalPriceController.text))
                              : await productController.createProduct(
                              productNameController.text,
                              productImgController.text,
                              int.parse(productQtyController.text),
                              int.parse(productUniPriceController.text),
                              int.parse(
                                  productTotalPriceController.text));
            
                          setState(() {
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(isUpdate
                                        ? 'Product Updated'
                                        : 'Product Created')));
                          });
                          Navigator.pop(context);
                          fetchData();
                        },
                        child: Text('Save')),
                  ],
                ),
              ],
            ),
          ),
        ));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Assignment CURD',
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),),
        backgroundColor: Colors.green,
      ),
      body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 10, childAspectRatio: 0.75),
          itemCount: productController.products.length,

          itemBuilder: (context, index) {
            var product = productController.products[index];

            return ProductCard(

              product: product,
              onDelete: () async {
                final bool? confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text(
                      'Confirm Delete',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    content: const Text('Are you sure you want to delete this product?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );

                if (confirm == true) {
                  // 🔹 Proceed to delete
                  productController.deleteProduct(product.sId.toString()).then((value) async {
                    if (value) {
                      fetchData();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Product Deleted')),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Product Not Deleted')),
                      );
                    }
                  });
                }
              },
              onEdit: () {
                productDialog(
                    name: product.productName,
                    img: product.img,
                    qty: product.qty,
                    uniPrice: product.unitPrice,
                    totalPrice: product.totalPrice,
                    id: product.sId.toString(),
                    isUpdate: true);
              },
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialog(isUpdate: false);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

