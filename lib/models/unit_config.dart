
import 'game_enums.dart';

class UnitConfig {
  final UnitType type;
  final String name;
  final Era era;
  final int cost;
  final double health;
  final double damage;
  final double speed;
  final double attackRange;
  final double attackSpeed; // attacks per second

  const UnitConfig({
    required this.type,
    required this.name,
    required this.era,
    required this.cost,
    required this.health,
    required this.damage,
    required this.speed,
    required this.attackRange,
    required this.attackSpeed,
  });
}

class UnitConfigs {
  static const Map<UnitType, UnitConfig> configs = {
    // Stone Age Units
    UnitType.clubman: UnitConfig(
      type: UnitType.clubman,
      name: 'Clubman',
      era: Era.stoneAge,
      cost: 50,
      health: 100,
      damage: 15,
      speed: 40,
      attackRange: 30,
      attackSpeed: 1.0,
    ),
    UnitType.slinger: UnitConfig(
      type: UnitType.slinger,
      name: 'Slinger',
      era: Era.stoneAge,
      cost: 75,
      health: 70,
      damage: 20,
      speed: 35,
      attackRange: 100,
      attackSpeed: 0.8,
    ),
    UnitType.dino: UnitConfig(
      type: UnitType.dino,
      name: 'Dinosaur',
      era: Era.stoneAge,
      cost: 150,
      health: 250,
      damage: 40,
      speed: 30,
      attackRange: 35,
      attackSpeed: 0.6,
    ),
    UnitType.caveman: UnitConfig(
      type: UnitType.caveman,
      name: 'Caveman',
      era: Era.stoneAge,
      cost: 40,
      health: 80,
      damage: 12,
      speed: 45,
      attackRange: 25,
      attackSpeed: 1.2,
    ),
    
    // Castle Age Units
    UnitType.swordsman: UnitConfig(
      type: UnitType.swordsman,
      name: 'Swordsman',
      era: Era.castleAge,
      cost: 100,
      health: 150,
      damage: 25,
      speed: 40,
      attackRange: 30,
      attackSpeed: 1.0,
    ),
    UnitType.archer: UnitConfig(
      type: UnitType.archer,
      name: 'Archer',
      era: Era.castleAge,
      cost: 120,
      health: 100,
      damage: 30,
      speed: 35,
      attackRange: 120,
      attackSpeed: 0.9,
    ),
    UnitType.knight: UnitConfig(
      type: UnitType.knight,
      name: 'Knight',
      era: Era.castleAge,
      cost: 200,
      health: 300,
      damage: 50,
      speed: 45,
      attackRange: 35,
      attackSpeed: 0.7,
    ),
    UnitType.catapult: UnitConfig(
      type: UnitType.catapult,
      name: 'Catapult',
      era: Era.castleAge,
      cost: 250,
      health: 200,
      damage: 60,
      speed: 20,
      attackRange: 150,
      attackSpeed: 0.4,
    ),
    UnitType.pikeman: UnitConfig(
      type: UnitType.pikeman,
      name: 'Pikeman',
      era: Era.castleAge,
      cost: 90,
      health: 130,
      damage: 22,
      speed: 38,
      attackRange: 40,
      attackSpeed: 1.1,
    ),
  };
}
