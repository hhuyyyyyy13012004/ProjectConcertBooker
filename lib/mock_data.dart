// file: lib/mock_data.dart
import 'models/ticket.dart';

List<Ticket> getMockTickets() {
  final List<Ticket> tickets = [];

  // Giả sử rạp có 6 hàng (A, B, C, D, E, F)
  final rows = ['A', 'B', 'C', 'D', 'E', 'F'];

  // Mỗi hàng có 8 ghế
  for (var row in rows) {
    for (var i = 1; i <= 8; i++) {

      // Logic giả lập: Hàng A là VIP, còn lại là Standard
      String type = (row == 'A') ? 'VIP' : 'Standard';

      // Logic giả lập giá tiền: VIP 1 triệu, thường 500k
      double price = (row == 'A') ? 1000000 : 500000;

      // Logic giả lập trạng thái:
      // Để test giao diện, ta hãy "cố tình" set vài ghế là đã bán ('booked')
      // Ví dụ: Các ghế số 3 và 4 coi như đã bán hết
      String status = 'available';
      if (i == 3 || i == 4) {
        status = 'booked';
      }

      tickets.add(Ticket(
        id: '$row$i', // ID ví dụ: A1, A2...
        seatRow: row,
        seatNumber: i,
        price: price,
        type: type,
        status: status,
      ));
    }
  }
  return tickets;
}