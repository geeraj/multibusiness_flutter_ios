import 'dart:convert';
import 'package:http/http.dart' as http;
import 'model_ad.dart';

class AdService {


  static Future<List<AdModel>> fetchAds() async {
    print('[info] We have in Ads method');
    //final response = await http.get(Uri.parse(apiUrl));

    final response = await http.get(
      //Uri.parse('http://192.168.0.112:8000/api/ads'), // Your PC's IP
      Uri.parse('http://multibusiness.velluvom.com/api/ads'),
      headers: {'Accept': 'application/json'},
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);

      print(data);
      return data.map((json) => AdModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load Ads");
    }
  }
}
