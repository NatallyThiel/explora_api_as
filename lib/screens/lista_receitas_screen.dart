import 'package:flutter/material.dart';
import '../models/receita.dart';
import '../services/api_service.dart';
import 'detalhe_receita_screen.dart';

class ListaReceitasScreen extends StatefulWidget {
  const ListaReceitasScreen({super.key});

  @override
  State<ListaReceitasScreen> createState() => _ListaReceitasScreenState();
}

class _ListaReceitasScreenState extends State<ListaReceitasScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Receita>> _futureReceitas;

  @override
  void initState() {
    super.initState();
    _futureReceitas = _apiService.buscarReceitas();
  }

  void _atualizarLista() {
    setState(() {
      _futureReceitas = _apiService.buscarReceitas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ExploraAPI — Receitas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Atualizar',
            onPressed: _atualizarLista,
          ),
        ],
      ),
      body: FutureBuilder<List<Receita>>(
        future: _futureReceitas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Carregando catálogo...'),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.warning_amber_rounded, size: 52, color: Colors.red),
                    const SizedBox(height: 12),
                    const Text(
                      'Não foi possível carregar as receitas.',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Verifique sua conexão e tente novamente.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _atualizarLista,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );
          }

          final receitas = snapshot.data ?? [];

          if (receitas.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.no_food_outlined, size: 52, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Nenhum item encontrado'),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: receitas.length,
            itemBuilder: (context, index) {
              final receita = receitas[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      receita.image,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.restaurant_menu, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  title: Text(
                    receita.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('Culinária: ${receita.cuisine}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetalheReceitaScreen(receita: receita),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}