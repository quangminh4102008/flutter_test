
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place_model.dart';

class ApiService {
  // IP 10.0.2.2 dành cho máy ảo Android.
  // Nếu dùng điện thoại thật, hãy thay bằng địa chỉ IP của máy tính trong cùng mạng WiFi.
  static const String baseUrl = "http://10.0.2.2:1337/api";

  static Future<List<Place>> getAllPlace() async {
    try {
      // THÊM ?populate=* VÀO CUỐI URL
      final response = await http.get(Uri.parse('$baseUrl/places?populate=*'));

      // Giữ lại dòng print này để kiểm tra
      print("API Response with populate: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data'];

        return data.map((item) => Place.fromJson(item)).toList();
      } else {
        throw Exception("Failed to load places from Strapi API");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}