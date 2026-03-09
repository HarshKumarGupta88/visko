import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visko/controller/cart_controller.dart';
import 'package:visko/pages/ProductPage/product_screen.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("My Cart"), centerTitle: true),
        body: Obx(() {
          if (cartController.cartProducts.isEmpty) {
            return const Center(child: Text("No Items in cart"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: cartController.cartProducts.length,

            itemBuilder: (context, index) {
              final item = cartController.cartProducts[index];

              return InkWell(
                onTap: () => Get.to(ProductScreen(productModel: item)),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  margin: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Row(
                    children: [
                      SizedBox(
                        width: 50,
                        child: Image.network(
                          item.image ?? "",
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title ?? "",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 3),

                            Text(
                              "\$ ${item.price}",
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          cartController.remove(index);
                        },
                        icon: Icon(Icons.cancel),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
