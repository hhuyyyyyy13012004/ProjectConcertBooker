class Concert {
  final String id;
  final String title;
  final String imageUrl;
  final String place;
  final DateTime date;
  final double priceMin;
  final String description;

  Concert({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.place,
    required this.date,
    required this.priceMin,
    required this.description,
  });

  factory Concert.fromJson(Map<String, dynamic>json){
    return Concert(
        id: json['id'],
        title: json['title'],
        imageUrl: json['imageUrl'],
        place: json['place'],
        date: DateTime.parse(json['date']),
        priceMin: json['priceMin'].toDouble(),
        description: json['description']
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'place': place,
      'date': date.toIso8601String(), // Chuyển ngày tháng thành chuỗi
      'priceMin': priceMin,
      'description': description,
    };
  }
}