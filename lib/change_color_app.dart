import 'package:flutter/material.dart';
import 'dart:math'; // Vẫn cần dùng Random để chọn màu từ danh sách

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  // 2. Định nghĩa một danh sách các màu (và tên của chúng)
  // Chúng ta dùng Map để lưu cả Tên (String) và giá trị màu (Color)
  final Map<String, Color> _colorMap = {
    'Tím': Colors.purple,
    'Đỏ': Colors.red,
    'Xanh Lam': Colors.blue,
    'Xanh Lá': Colors.green,
    'Vàng': Colors.yellow,
    'Cam': Colors.orange,
    'Hồng': Colors.pink,
    'Nâu': Colors.brown,
    'Xám': Colors.grey,
  };

  // Màu gốc để "Đặt lại"
  final String _initialColorName = 'Tím';
  final Color _initialColor = Colors.purple;

  // 3. Biến trạng thái để lưu tên và màu hiện tại
  late String _currentColorName;
  late Color _backgroundColor;
  final Random _random = Random();

  // 4. Dùng initState() để thiết lập giá trị ban đầu khi widget được tạo
  @override
  void initState() {
    super.initState();
    _currentColorName = _initialColorName;
    _backgroundColor = _initialColor;
  }

  // 5. Cập nhật hàm _changeColor
  void _changeColor() {
    setState(() {
      // Lấy danh sách tất cả các "Tên màu" từ Map
      List<String> colorNames = _colorMap.keys.toList();
      // Chọn ngẫu nhiên một tên từ danh sách
      _currentColorName = colorNames[_random.nextInt(colorNames.length)];
      // Cập nhật màu nền tương ứng với tên đó
      _backgroundColor = _colorMap[_currentColorName]!;
    });
  }

  // 6. Thêm hàm _resetColor (Yêu cầu mới: Nút Đặt lại)
  void _resetColor() {
    setState(() {
      _currentColorName = _initialColorName;
      _backgroundColor = _initialColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        // Icon
        leading: const Icon(Icons.color_lens_outlined),

        // 1. Thêm màu nền (giống Bài 1)
        backgroundColor: Colors.blue[100],

        // 2. Căn giữa tiêu đề (giống Bài 1)
        centerTitle: true,

        title: const Text('Ứng dụng Đổi màu nền'),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Màu hiện tại',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            // 7. Hiển thị Tên màu (thay vì mã Hex)
            Text(
              _currentColorName,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white70,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 50),

            // 8. Cập nhật các nút (dùng Row để đặt cạnh nhau)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Đổi màu (có icon)
                ElevatedButton.icon(
                  onPressed: _changeColor,
                  icon: const Icon(Icons.palette), // Icon đổi màu
                  label: const Text('Đổi màu'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(width: 16), // Khoảng cách giữa 2 nút
                // Nút Đặt lại (có icon)
                ElevatedButton.icon(
                  onPressed: _resetColor,
                  icon: const Icon(Icons.refresh), // Icon đặt lại
                  label: const Text('Đặt lại'),
                  style: ElevatedButton.styleFrom(
                    // Style khác cho nút đặt lại
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}