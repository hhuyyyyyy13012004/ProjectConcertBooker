import 'ticket.dart';

class Booking {
  final String id;
  final String userId;
  final String concertId;

  final List<Ticket> tickets;
  final double totalPrice;

  final DateTime bookingDate;
  final String status;

  Booking({
    required this.id,
    required this.userId,
    required this.concertId,
    required this.tickets,
    required this.totalPrice,
    required this.bookingDate,
    required this.status
  });
}