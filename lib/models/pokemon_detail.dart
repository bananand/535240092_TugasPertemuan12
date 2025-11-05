class PokemonDetail {
  final String id;
  final String name;
  final String image;
  final String rarity;
  final String illustrator;
  final String description;
  final int hp;
  final List<String> types;
  final List<Attack> attacks;

  PokemonDetail({
    required this.id,
    required this.name,
    required this.image,
    required this.rarity,
    required this.illustrator,
    required this.description,
    required this.hp,
    required this.types,
    required this.attacks,
  });

  factory PokemonDetail.fromJson(Map<String, dynamic> json) {
    return PokemonDetail(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      rarity: json['rarity'] ?? '',
      illustrator: json['illustrator'] ?? '',
      description: json['description'] ?? '',
      hp: json['hp'] ?? 0,
      types: List<String>.from(json['types'] ?? []),
      attacks: (json['attacks'] as List?)
              ?.map((a) => Attack.fromJson(a))
              .toList() ??
          [],
    );
  }
}

class Attack {
  final String name;
  final String? effect;
  final int? damage;

  Attack({required this.name, this.effect, this.damage});

  factory Attack.fromJson(Map<String, dynamic> json) {
    return Attack(
      name: json['name'],
      effect: json['effect'],
      damage: json['damage'] is int ? json['damage'] : null,
    );
  }
}
