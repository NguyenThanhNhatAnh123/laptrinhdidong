import 'package:flutter/material.dart';
// Import file HotelCard bạn vừa tạo
import 'hotel_card.dart';

class HotelBookingApp extends StatelessWidget {
  const HotelBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Thanh AppBar trên cùng (màu vàng)
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 120, // Tăng chiều cao để chứa 2 thanh
        flexibleSpace: SafeArea(
          child: Column(
            children: [
              // Thanh 1: Quay lại, Tên, Ngày
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back, color: Colors.black),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Xung quanh vị trí hiện tại',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '23 thg 10 — 24 thg 10',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              // Thanh 2: Sắp xếp, Lọc, Bản đồ
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildFilterButton(Icons.swap_vert, 'Sắp xếp'),
                  _buildFilterButton(Icons.filter_list, 'Lọc'),
                  _buildFilterButton(Icons.map_outlined, 'Bản đồ'),
                ],
              ),
              const Divider(height: 1, thickness: 1), // Đường kẻ
            ],
          ),
        ),
      ),
      body: ListView(
        children: const [
          // Dùng Widget "HotelCard" đã tạo
          // (Tôi dùng link ảnh placeholder, bạn có thể đổi)
          HotelCard(
            title: 'aHill Boutique',
            imageUrl: 'assets/images/Picture5.jpg',
            ratingScore: '9,5',
            ratingText: 'Xuất sắc',
            reviewCount: '95 đánh giá',
            location: 'Huế · Cách bạn 0,6km',
            roomInfo: '1 suite riêng tư: 1 giường',
            price: 'US\$109',
          ),
          HotelCard(
            title: 'An Nam Hue Boutique',
            imageUrl: 'assets/images/Picture6.jpg',
            ratingScore: '9,2',
            ratingText: 'Tuyệt hảo',
            reviewCount: '34 đánh giá',
            location: 'Cư Chinh · Cách bạn 0,9km',
            roomInfo: '1 phòng khách sạn: 1 giường',
            price: 'US\$20',
          ),
          HotelCard(
            title: 'Hue Jade Hill Villa',
            imageUrl: 'assets/images/Picture7.jpg',
            ratingScore: '8,0',
            ratingText: 'Rất tốt',
            reviewCount: '1 đánh giá',
            location: 'Cư Chinh · Cách bạn 1,3km',
            roomInfo: '1 biệt thự nguyên căn – 1.000 m²',
            extraInfo: '4 giường • 3 phòng ngủ • 1 phòng khách...',
            price: 'US\$285',
          ),
        ],
      ),
    );
  }

  // Widget phụ cho các nút Lọc, Sắp xếp
  Widget _buildFilterButton(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue[700]),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: Colors.blue[700],
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
