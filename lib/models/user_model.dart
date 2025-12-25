class UserModel {
  final String id;
  final String email;
  final String fullName;
  final String phoneNumber;
  final String avatarUrl;
  final String role; // 'admin' hoặc 'user'

  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.avatarUrl,
    this.role = 'user', // Mặc định ai đăng ký mới cũng chỉ là user thường
  });

  // 1. fromJson: Chuyển dữ liệu từ Firestore về App
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? 'No Name',
      phoneNumber: json['phoneNumber'] ?? '',

      // Xử lý ảnh: Nếu không có ảnh thì dùng ảnh mặc định (placeholder)
      avatarUrl: json['avatarUrl'] ?? 'https://i.imgur.com/BoN9kdC.png',

      role: json['role'] ?? 'user',
    );
  }

  // 2. toJson: Đẩy dữ liệu lên Firestore
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'avatarUrl': avatarUrl,
      'role': role,
    };
  }
}