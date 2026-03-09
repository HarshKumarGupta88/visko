import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visko/controller/cart_controller.dart';
import 'package:visko/models/product_model.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key, required this.productModel});

  final ProductModel productModel;
  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text(productModel.title!), centerTitle: true),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            cartController.addToCart(productModel);
          },
          child: Text("Add to Cart"),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 200,
                  child: Image.network(
                    productModel.image ?? "",
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  productModel.title ?? "",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),
                const SizedBox(height: 5),

                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text(
                    "Category: ${productModel.category}",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(height: 10),

                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text(
                    "\$ ${productModel.price.toString()}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Rates: ${productModel.rating!["rate"]}",
                      style: TextStyle(fontSize: 18, color: Colors.green),
                      textAlign: TextAlign.justify,
                    ),
                    Text(
                      "Reviews: ${productModel.rating!["count"]}",
                      style: TextStyle(fontSize: 18, color: Colors.blue),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Text(
                  productModel.description ?? "",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
