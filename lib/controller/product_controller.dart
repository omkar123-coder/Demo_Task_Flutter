import 'package:demo_task/model/product_model.dart';
import 'package:demo_task/service/api_service.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  List <ProductModel> products = [];
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading = true;
      update();

      final data = await ApiService.fetchProduct();
      products = data;
    } 
    catch (e) {
      print('Error : $e');
    } finally {
      isLoading = false;
      update();
    }
  }
}
