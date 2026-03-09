import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:visko/models/product_model.dart';

class ProductController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<ProductModel> products = <ProductModel>[].obs;

  final Dio dio = Dio();

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;

    try {
      final res = await dio.get("https://fakestoreapi.com/products");

      print("Fetched response ✅✅ ==: $res");
      print("Fetched product data ==: ${res.data}");

      products.value =
          (res.data as List).map((p) => ProductModel.fromJson(p)).toList();

      print("product list 1️⃣1️⃣ : $products");
    } catch (e) {
      print("error in fetching products : $e");
    } finally {
      isLoading.value = false;
    }
  }
}
