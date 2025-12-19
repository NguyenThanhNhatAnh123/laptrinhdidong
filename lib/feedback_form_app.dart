import 'package:flutter/material.dart';

class FeedbackFormApp extends StatefulWidget {
  const FeedbackFormApp({super.key});

  @override
  State<FeedbackFormApp> createState() => _FeedbackFormAppState();
}

class _FeedbackFormAppState extends State<FeedbackFormApp> {
  // 1. Key để quản lý Form
  final _formKey = GlobalKey<FormState>();

  // 2. Controller cho ô nhập liệu văn bản
  final _nameController = TextEditingController();
  final _contentController = TextEditingController();

  // 3. Biến lưu số sao đang chọn (Mặc định là 4 sao giống trong ảnh)
  int _selectedStar = 4;

  // Danh sách các lựa chọn sao
  final List<int> _starOptions = [1, 2, 3, 4, 5];

  @override
  void dispose() {
    _nameController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  // 4. Hàm xử lý khi nhấn nút Gửi
  void _submitFeedback() {
    if (_formKey.currentState!.validate()) {
      // Hiển thị thông báo thành công
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Cảm ơn bạn ${_nameController.text} đã đánh giá $_selectedStar sao!',
          ),
          backgroundColor: Colors.deepOrange,
        ),
      );

      // In ra console để kiểm tra
      print('Họ tên: ${_nameController.text}');
      print('Số sao: $_selectedStar');
      print('Nội dung: ${_contentController.text}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gửi phản hồi'),
        backgroundColor: Colors.deepOrange, // Màu cam giống ảnh
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // -----------------------------------------
                // 1. Ô nhập Họ tên
                // -----------------------------------------
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Họ tên',
                    hintText: 'Vui lòng nhập họ tên',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập họ tên';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // -----------------------------------------
                // 2. Menu chọn Sao (DropdownButtonFormField)
                // -----------------------------------------
                DropdownButtonFormField<int>(
                  value: _selectedStar,
                  decoration: const InputDecoration(
                    labelText: 'Đánh giá (1 - 5 sao)',
                    prefixIcon: Icon(Icons.star),
                    border: OutlineInputBorder(),
                  ),
                  // Tạo danh sách các mục trong menu
                  items: _starOptions.map((int value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text('$value sao'),
                    );
                  }).toList(),
                  // Khi chọn mục mới thì cập nhật biến _selectedStar
                  onChanged: (newValue) {
                    setState(() {
                      _selectedStar = newValue!;
                    });
                  },
                ),
                const SizedBox(height: 20),

                // -----------------------------------------
                // 3. Ô nhập Nội dung góp ý (Nhiều dòng)
                // -----------------------------------------
                TextFormField(
                  controller: _contentController,
                  // maxLines: 5 giúp ô nhập cao hơn để viết nhiều dòng
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Nội dung góp ý',
                    hintText: 'Nhập nội dung góp ý của bạn...',
                    prefixIcon: Icon(Icons.feedback), // Icon tin nhắn
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true, // Căn icon lên trên cùng
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập nội dung góp ý';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                // -----------------------------------------
                // 4. Nút Gửi phản hồi
                // -----------------------------------------
                SizedBox(
                  width: double.infinity, // Nút rộng full màn hình (tùy chọn)
                  child: ElevatedButton.icon(
                    onPressed: _submitFeedback,
                    icon: const Icon(Icons.send),
                    label: const Text('Gửi phản hồi'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange, // Màu cam
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
