import 'dart:convert';
import 'package:http/http.dart' as http;
import 'model_banner.dart';

class BannerService {


  static Future<List<BannerModel>> fetchBanners() async {
    print('[info] We have in Banner method');
    //final response = await http.get(Uri.parse(apiUrl));

    final response = await http.get(
      //Uri.parse('http://192.168.0.112:8000/api/banners'), // Your PC's IP
      Uri.parse('http://multibusiness.velluvom.com/api/banners'),
      headers: {'Accept': 'application/json'},
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);

      print(data);
      return data.map((json) => BannerModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load banners");
    }
  }
}
