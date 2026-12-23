import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class TimeService {
  Future<DateTime> getBaghdadTime() async {
    final url = Uri.parse(
      'https://api.weatherapi.com/v1/current.json'
          '?key=$weatherApiKey&q=$weatherApiCity',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final localTime = data['location']['localtime'];

      return DateTime.parse(localTime);
    } else {
      throw Exception('Failed to load Baghdad time');
    }
  }
}