class Receita {
  final int id;
  final String name;
  final String image;
  final String cuisine;
  final String difficulty;
  final int cookTimeMinutes;

  Receita({
    required this.id,
    required this.name,
    required this.image,
    required this.cuisine,
    required this.difficulty,
    required this.cookTimeMinutes,
  });

  factory Receita.fromJson(Map<String, dynamic> json) {
    return Receita(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Sem nome',
      image: json['image'] ?? '',
      cuisine: json['cuisine'] ?? 'Não informada',
      difficulty: json['difficulty'] ?? 'Não informada',
      cookTimeMinutes: json['cookTimeMinutes'] ?? 0,
    );
  }
}