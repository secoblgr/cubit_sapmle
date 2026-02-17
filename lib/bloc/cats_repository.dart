import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/cat.dart';

abstract class CatsRepository {
  Future<List<Cat>> getCats();
}

class GetCatsRepository implements CatsRepository {
  final baseUrl = "https://hwasampleapi.firebaseio.com/http.json";

  @override
  Future<List<Cat>> getCats() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == HttpStatus.ok) {
      final json = jsonDecode(response.body) as List;
      return json.map((e) => Cat.fromJson(e)).toList();
    }
    throw  Exception("Fetch error, ${response.statusCode}");
  }

}
