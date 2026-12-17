import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';
import 'models/media_item.dart';

class ApiService {
  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
    'User-Agent': 'okhttp/4.9.3',
  };

  static Future<String> checkIp() async {
    final response = await http.get(
      Uri.parse(ApiConfig.whatIsMyIpUrl),
      headers: defaultHeaders,
    );
    if (response.statusCode == 200) {
      return response.body;
    }
    throw Exception('فشل فحص الاتصال: ${response.statusCode}');
  }

  static Future<List<MediaItem>> fetchMediaList(
    String path, {
    Map<String, String>? queryParams,
    String? token,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$path')
        .replace(queryParameters: queryParams);

    final headers = Map<String, String>.from(defaultHeaders);
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    final response = await http.get(uri, headers: headers);
    if (response.statusCode != 200) {
      throw Exception('خطأ من السيرفر (${response.statusCode})');
    }

    final decoded = jsonDecode(response.body);
    List<dynamic> items = [];

    if (decoded is List) {
      items = decoded;
    } else if (decoded is Map<String, dynamic>) {
      items = (decoded['data'] ??
              decoded['items'] ??
              decoded['videos'] ??
              decoded['results'] ??
              []) as List<dynamic>;
    }

    return items
        .whereType>()
        .map((e) => MediaItem.fromJson(e))
        .toList();
  }

  static Future> getUserInfo(String token) async {
    final response = await http.get(
      Uri.parse(ApiConfig.userInfoUrl),
      headers: {
        ...defaultHeaders,
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    throw Exception('فشل جلب بيانات المستخدم: ${response.statusCode}');
  }
}
