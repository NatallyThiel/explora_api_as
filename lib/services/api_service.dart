import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/receita.dart';

class ApiService {
  final String _baseUrl = 'https://dummyjson.com/recipes?limit=15';

  Future<List<Receita>> buscarReceitas() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> listaRecipes = data['recipes'] ?? [];

      return listaRecipes.map((json) => Receita.fromJson(json)).toList();
    } else {
      throw Exception('Erro ao buscar receitas. Código: ${response.statusCode}');
    }
  }
}