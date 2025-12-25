class Ticket {
  final String id;
  final String seatRow;
  final int seatNumber;
  final double price;
  String status;
  final String type;
  Ticket({
    required this.id,
    required this.seatRow,
    required this.seatNumber, required this.price,
    this.status = 'available', required this.type
  });
  factory Ticket.fromJson(Map<String, dynamic>json){
    return Ticket(
        id: json['id'] ?? '',
        seatRow: json['seatRow'] ?? '',
        seatNumber: json['seatNumber'] ?? 0,
        price: (json['price'] as num?)?.toDouble() ?? 0.0,
        type: json['type'] ?? 'standard',
        status: json['status'] ?? 'available',
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'id': id,
      'seatRow': seatRow,
      'seatNumber': seatNumber,
      'price': price,
      'status': status,
      'type': type,
    };
  }
}