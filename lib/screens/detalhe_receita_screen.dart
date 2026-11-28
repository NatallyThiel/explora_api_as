import 'package:flutter/material.dart';
import '../models/receita.dart';

class DetalheReceitaScreen extends StatelessWidget {
  final Receita receita;

  const DetalheReceitaScreen({super.key, required this.receita});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhe'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                receita.image,
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 230,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.broken_image, size: 60, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              receita.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24),
            _itemDetalhe('ID', '${receita.id}'),
            _itemDetalhe('Culinária', receita.cuisine),
            _itemDetalhe('Dificuldade', receita.difficulty),
            _itemDetalhe('Tempo de preparo', '${receita.cookTimeMinutes} min'),
          ],
        ),
      ),
    );
  }

  Widget _itemDetalhe(String rotulo, String valor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$rotulo: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Expanded(
            child: Text(
              valor,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}