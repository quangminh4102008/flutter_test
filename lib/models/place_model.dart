// lib/models/place_model.dart

class Place {
  final int id;
  final String name;
  final String imageUrl;
  final double rating;

  Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
  });

  // HÀM `fromJson` ĐÃ ĐƯỢC SỬA LẠI ĐỂ PHÙ HỢP VỚI DỮ LIỆU THỰC TẾ
  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      // Lấy dữ liệu trực tiếp từ `json`, không cần 'attributes' nữa
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Không có tên',
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}