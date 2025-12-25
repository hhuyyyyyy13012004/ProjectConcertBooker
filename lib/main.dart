// file: lib/main.dart
import 'package:flutter/material.dart';

// 1. Import các file cần thiết (Quan trọng!)
import 'screens/seat_selection_screen.dart';
import 'mock_data.dart'; // Để lấy hàm getMockTickets

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Lấy dữ liệu giả ra
    final myMockTickets = getMockTickets();

    return MaterialApp(
      debugShowCheckedModeBanner: false, // Tắt chữ DEBUG ở góc phải cho đẹp
      title: 'Booking Concert App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Dùng giao diện Material 3 mới nhất
      ),

      // 3. Đặt màn hình chọn ghế làm màn hình chính
      // Truyền dữ liệu vé vào đây
      home: SeatSelectionScreen(allTickets: myMockTickets),
    );
  }
}