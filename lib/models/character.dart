// lib/models/character.dart

enum Faction { shu, wei, wu, others }

class Character {
  final String id;
  final String name;
  final String model;
  final Faction faction;
  final String description;
  final String image;

  const Character({
    required this.id,
    required this.name,
    required this.model,
    required this.faction,
    required this.description,
    required this.image,
  });

  String get heroTag => 'character-hero-$id';

  String get factionName {
    switch (faction) {
      case Faction.shu:
        return 'Shu';
      case Faction.wei:
        return 'Wei';
      case Faction.wu:
        return 'Wu';
      case Faction.others:
        return 'Others';
    }
  }
}
