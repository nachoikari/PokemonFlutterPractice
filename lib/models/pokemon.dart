class Pokemon{
  final String name;
  final String imageUrl;
  final int height;
  final int weight;

  Pokemon({
    required this.name,
    required this.imageUrl,
    required this.height,
    required this.weight,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json['name'],
      imageUrl: json['sprites']['front_default'] ?? '',
      height: json['height'] * 10,
      weight: json['weight'] / 10,
    );
  }

}