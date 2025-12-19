import 'package:dio/dio.dart';
import 'product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    try {
      var response = await dio.get('https://fakestoreapi.com/products');

      if (response.statusCode == 200) {
        List data = response.data;
        // QUAN TRỌNG: Phải return kết quả map
        return data.map((x) => Product.fromJson(x)).toList();
      } else {
        print('Lỗi kết nối: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Lỗi: $e');
      return [];
    }
  }
}

// Khai báo biến toàn cục để dùng bên my_product
var test_api = API();
