import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:yousube7/models.dart';

class ApiService{
  static const String baseUrl = 'http://192.168.137.1:8000';
  static Future<List<Video>>fetchVideos() async{
    final response = await http.get(Uri.parse('$baseUrl/api/video/'));
    if(response.statusCode == 200){
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Video.fromJson(json)).toList();
    }
    else {
      throw Exception('Failed to load videos');
    }
  }
}