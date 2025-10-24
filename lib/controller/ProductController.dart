import 'dart:convert';
import 'package:assignment_curd/utils/Urls.dart';
import 'package:http/http.dart' as http;
import '../model/ProductModel.dart';

class ProductController{
  List<Data> products = [];

  Future fetchProduct() async {
    final response = await http.get(Uri.parse(Urls.readProduct));

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      ProductModel model = ProductModel.fromJson(data);
      products = model.data ?? [];
    }
  }


  Future<bool> createProduct(String name, String image, int qty, int unitPrice, int totalPrice) async {
    final response = await http.post(Uri.parse(Urls.createProduct),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(
            {
              "ProductName": name,
              "ProductCode": DateTime.now().microsecondsSinceEpoch,
              "Img": image,
              "Qty": qty,
              "UnitPrice": unitPrice,
              "TotalPrice": totalPrice
            }
        )
    );

    if(response.statusCode == 200){
      await fetchProduct();
      return true;
    }
    return false;

  }



  Future<bool> updateProduct(String productId, String name, String image, int qty, int unitPrice, int totalPrice) async {
    final response = await http.post(Uri.parse(Urls.updateProduct(productId)),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(
            {
              "ProductName": name,
              "ProductCode": DateTime.now().microsecondsSinceEpoch,
              "Img": image,
              "Qty": qty,
              "UnitPrice": unitPrice,
              "TotalPrice": totalPrice
            }
        )
    );

    if(response.statusCode == 200){
      await fetchProduct();
      return true;
    }
    return false;

  }


  /*Future<bool> updateProduct(ProductModel productModel) async {
    final response = await http.post(Uri.parse(Urls.updateProduct(productModel.data)),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(productModel.toJson()),
    );
    if(response.statusCode == 200){
      await fetchProduct();
      return true;
    }
    return false;

  }*/

  Future<bool> deleteProduct(String productId) async {
    final response = await http.get(Uri.parse(Urls.deleteProduct(productId)));

    if(response.statusCode == 200){
      return true;
    }
    return false;

  }

}