import 'package:flutter/material.dart';
import 'api.dart'; // Đảm bảo đúng đường dẫn
import 'product.dart'; // Đảm bảo đúng đường dẫn

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Màu nền xám nhạt giúp các thẻ sản phẩm màu trắng nổi bật hơn
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Cửa hàng Online'),
        backgroundColor: Colors.orange, // Màu cam giống Shopee
        foregroundColor: Colors.white,
        actions: [
          // Thêm icon giỏ hàng cho giống thật
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: test_api.getAllProduct(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return myGridProduct(snapshot.data!);
          } else {
            return const Center(child: Text("Không có dữ liệu"));
          }
        },
      ),
    );
  }

  // Chuyển từ ListView sang GridView
  Widget myGridProduct(List<Product> ls) {
    return GridView.builder(
      padding: const EdgeInsets.all(10), // Khoảng cách viền ngoài
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Hiển thị 2 cột
        childAspectRatio:
        0.7, // Tỷ lệ chiều rộng/chiều cao (0.7 nghĩa là cao hơn rộng)
        crossAxisSpacing: 10, // Khoảng cách giữa 2 cột
        mainAxisSpacing: 10, // Khoảng cách giữa 2 hàng
      ),
      itemCount: ls.length,
      itemBuilder: (context, index) {
        return itemProduct(ls[index]);
      },
    );
  }

  // Widget hiển thị từng sản phẩm (Card)
  Widget itemProduct(Product p) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2), // Đổ bóng nhẹ xuống dưới
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Phần Ảnh sản phẩm
          Expanded(
            flex: 3, // Chiếm 3 phần chiều cao
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(8),
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(
                  8,
                ), // Padding để ảnh không sát viền
                color: Colors.white,
                child: Image.network(
                  p.image,
                  fit: BoxFit.contain, // Hiển thị trọn vẹn ảnh
                ),
              ),
            ),
          ),

          // 2. Phần thông tin (Tên và Giá)
          Expanded(
            flex: 2, // Chiếm 2 phần chiều cao
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Tên sản phẩm
                  Text(
                    p.title,
                    maxLines: 2, // Chỉ hiện tối đa 2 dòng
                    overflow:
                    TextOverflow.ellipsis, // Dài quá thì hiện dấu "..."
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),

                  // Giá và nút mua
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Giá tiền màu đỏ
                      Text(
                        "\$${p.price}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red, // Màu đỏ đặc trưng TMĐT
                        ),
                      ),
                      // Nút cộng nhỏ
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          size: 16,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
