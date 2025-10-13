
import 'game_enums.dart';

class TowerConfig {
  final TowerType type;
  final String name;
  final Era era;
  final int cost;
  final double health;
  final double damage;
  final double attackRange;
  final double attackSpeed;

  const TowerConfig({
    required this.type,
    required this.name,
    required this.era,
    required this.cost,
    required this.health,
    required this.damage,
    required this.attackRange,
    required this.attackSpeed,
  });
}

class TowerConfigs {
  static const Map<TowerType, TowerConfig> configs = {
    // Stone Age Towers
    TowerType.rockThrower: TowerConfig(
      type: TowerType.rockThrower,
      name: 'Rock Thrower',
      era: Era.stoneAge,
      cost: 100,
      health: 200,
      damage: 20,
      attackRange: 120,
      attackSpeed: 1.0,
    ),
    TowerType.woodenSpikes: TowerConfig(
      type: TowerType.woodenSpikes,
      name: 'Wooden Spikes',
      era: Era.stoneAge,
      cost: 80,
      health: 150,
      damage: 15,
      attackRange: 50,
      attackSpeed: 1.5,
    ),
    TowerType.stoneWall: TowerConfig(
      type: TowerType.stoneWall,
      name: 'Stone Wall',
      era: Era.stoneAge,
      cost: 120,
      health: 300,
      damage: 10,
      attackRange: 40,
      attackSpeed: 0.8,
    ),
    
    // Castle Age Towers
    TowerType.arrowTower: TowerConfig(
      type: TowerType.arrowTower,
      name: 'Arrow Tower',
      era: Era.castleAge,
      cost: 150,
      health: 250,
      damage: 30,
      attackRange: 140,
      attackSpeed: 1.2,
    ),
    TowerType.cannonTower: TowerConfig(
      type: TowerType.cannonTower,
      name: 'Cannon Tower',
      era: Era.castleAge,
      cost: 250,
      health: 300,
      damage: 50,
      attackRange: 160,
      attackSpeed: 0.6,
    ),
    TowerType.stoneFortress: TowerConfig(
      type: TowerType.stoneFortress,
      name: 'Stone Fortress',
      era: Era.castleAge,
      cost: 200,
      health: 500,
      damage: 20,
      attackRange: 80,
      attackSpeed: 1.0,
    ),
    TowerType.guardTower: TowerConfig(
      type: TowerType.guardTower,
      name: 'Guard Tower',
      era: Era.castleAge,
      cost: 180,
      health: 280,
      damage: 35,
      attackRange: 130,
      attackSpeed: 1.0,
    ),
  };
}
