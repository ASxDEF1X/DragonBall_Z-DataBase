class Character {
  const Character({
    required this.id,
    required this.name,
    required this.race,
    required this.gender,
    required this.affiliation,
    required this.ki,
    required this.maxKi,
    required this.imageUrl,
    required this.description,
  });

  final int id;
  final String name;
  final String race;
  final String gender;
  final String affiliation;
  final String ki;
  final String maxKi;
  final String imageUrl;
  final String description;

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: _asInt(json['id']),
      name: _asString(json['name'], fallback: 'Неизвестный боец'),
      race: _asString(json['race'], fallback: 'Unknown'),
      gender: _asString(json['gender'], fallback: 'Unknown'),
      affiliation: _asString(json['affiliation'], fallback: 'Other'),
      ki: _asString(json['ki'], fallback: '—'),
      maxKi: _asString(json['maxKi'], fallback: '—'),
      imageUrl: _asString(json['image']),
      description: _asString(json['description']),
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static String _asString(Object? value, {String fallback = ''}) {
    final result = value?.toString().trim() ?? '';
    return result.isEmpty ? fallback : result;
  }
}
