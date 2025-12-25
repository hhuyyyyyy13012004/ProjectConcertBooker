import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
class BookingSummaryScreen extends StatelessWidget{
  final List<String> selectedSeatIds;

  const BookingSummaryScreen({
    super.key,
    required this.selectedSeatIds
  });
  @override
  Widget build(BuildContext context){
    final double pricePerTicket = 500000;

    final double totalPrice = selectedSeatIds.length * pricePerTicket;
    final currencyFormatter = NumberFormat.currency(locale: 'vi_VN', symbol: 'đ');
    return Scaffold(
      appBar: AppBar(title: const Text("Xác nhận đơn hàng")),
      body: Padding(
          padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Thông tin đặt vé",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Text("Số lượng ghế: ${selectedSeatIds.length}"),

            const Divider(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tổng tiền:", style: TextStyle(fontSize: 18)),
                Text(
                  currencyFormatter.format(totalPrice),
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.red,
                    fontWeight: FontWeight.bold
                  ),
                )
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: (){
                    print("Tiến hành thanh toán...");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text("THANH TOÁN"),
              ),
            )
          ],
        ),
      ),
    );
  }
}