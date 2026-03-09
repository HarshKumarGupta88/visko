import 'package:get/get.dart';
import 'package:visko/models/product_model.dart';

class CartController extends GetxController {
  RxList<ProductModel> cartProducts = <ProductModel>[].obs;

  void addToCart(ProductModel pm) {
    cartProducts.add(pm);
    Get.snackbar("Added", "Product added in cart.");
  }

  void remove(int inx) {
    cartProducts.removeAt(inx);
    Get.snackbar("Removed", "Product removed successfully.");
  }
}
