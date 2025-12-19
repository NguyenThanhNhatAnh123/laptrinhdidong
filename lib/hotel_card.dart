import 'package:flutter/material.dart';

class HotelCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String ratingScore;
  final String ratingText;
  final String reviewCount;
  final String location;
  final String price;
  final String? roomInfo; // Biến này có thể null (ví dụ: aHill)
  final String? extraInfo; // Biến này có thể null (ví dụ: An Nam)

  const HotelCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.ratingScore,
    required this.ratingText,
    required this.reviewCount,
    required this.location,
    required this.price,
    this.roomInfo,
    this.extraInfo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      clipBehavior: Clip.antiAlias, // Để bo góc cho cả ảnh
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Phần ảnh (dùng Stack để đè tag "Bao bữa sáng")
          Stack(
            children: [
              Image.asset(
                // <-- Đổi từ network sang asset
                imageUrl,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
              // Tag "Bao bữa sáng"
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    'Bao bữa sáng',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // 2. Phần nội dung (dùng Padding)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dòng Tiêu đề và icon Trái tim
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite_border, color: Colors.grey[700]),
                  ],
                ),
                const SizedBox(height: 4),

                // Dòng Đánh giá (9,5 Xuất sắc...)
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.blue[800],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        ratingScore,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      ratingText,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text('· $reviewCount'),
                  ],
                ),
                const SizedBox(height: 8),

                // Dòng Vị trí
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.grey[700],
                    ),
                    const SizedBox(width: 4),
                    Text(location),
                  ],
                ),
                const SizedBox(height: 4),

                // Dòng thông tin phòng (nếu có)
                if (roomInfo != null)
                  Text(
                    roomInfo!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                // Dòng thông tin thêm (nếu có)
                if (extraInfo != null)
                  Text(extraInfo!, style: const TextStyle(fontSize: 13)),

                const SizedBox(height: 12),

                // Dòng Giá tiền
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                // Dòng "Đã bao gồm thuế"
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Đã bao gồm thuế và phí',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
