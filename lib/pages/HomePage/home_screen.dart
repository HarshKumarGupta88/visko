import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visko/controller/auth_controller.dart';
import 'package:visko/controller/product_controller.dart';
import 'package:visko/pages/CartPage/cart_screen.dart';
import 'package:visko/pages/ProductPage/product_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final AuthController authController = Get.put(AuthController());
  final ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Products"),
          actions: [
            IconButton(
              onPressed: () {
                Get.to(CartScreen());
              },
              icon: const Icon(Icons.shopping_bag),
            ),
            IconButton(
              onPressed: () {
                authController.logoutUser();
              },
              icon: const Icon(Icons.logout),
            ),
          ],
        ),

        body: Obx(() {
          if (productController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productController.products.isEmpty) {
            return const Center(child: Text("No data found"));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: productController.products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              final item = productController.products[index];

              return InkWell(
                onTap: () => Get.to(ProductScreen(productModel: item)),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          item.image ?? "",
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(height: 6),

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
              );
            },
          );
        }),
      ),
    );
  }
}
