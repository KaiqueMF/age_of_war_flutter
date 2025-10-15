import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import '../models/game_enums.dart';
import '../models/unit_config.dart';
import '../models/tower_config.dart';
import '../utils/game_constants.dart';
import '../components/base/game_base.dart';
import '../components/units/game_unit.dart';
import '../components/towers/game_tower.dart';
import '../components/projectiles/projectile.dart';
import '../components/projectiles/special_attack.dart';
import 'game_state.dart';

class AgeOfWarGame extends FlameGame with PanDetector {
  final GameState gameState;

  late GameBase playerBase;
  late GameBase enemyBase;

  final List<GameUnit> units = [];
  final List<GameTower> towers = [];
  final List<Projectile> projectiles = [];
  final List<SpecialAttack> specialAttacks = [];

  double aiTimer = 0;
  final Random random = Random();
  
  // Camera panning
  Vector2? _dragStart;
  Vector2? _cameraStartPosition;

  AgeOfWarGame({required this.gameState});

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Set camera with fixed resolution
    camera.viewfinder.visibleGameSize = Vector2(
      GameConstants.gameWidth,
      GameConstants.gameHeight,
    );
    camera.viewfinder.anchor = Anchor.topLeft;
    
    // Start camera focused on player base
    camera.viewfinder.position = Vector2(0, 0);

    // Create bases
    playerBase = GameBase(
      team: Team.player,
      position: Vector2(GameConstants.playerBaseX, GameConstants.baseY),
    );

    enemyBase = GameBase(
      team: Team.enemy,
      position: Vector2(GameConstants.enemyBaseX, GameConstants.baseY),
    );

    await world.add(playerBase);
    await world.add(enemyBase);
  }
  
  // Pan gesture handlers for camera movement
  @override
  void onPanStart(DragStartInfo info) {
    _dragStart = info.eventPosition.global;
    _cameraStartPosition = camera.viewfinder.position.clone();
  }
  
  @override
  void onPanUpdate(DragUpdateInfo info) {
    if (_dragStart == null || _cameraStartPosition == null) return;
    
    final delta = info.eventPosition.global - _dragStart!;
    
    // Move camera in opposite direction of drag (natural scrolling)
    final newPosition = _cameraStartPosition! - delta;
    
    // Clamp camera position to world bounds
    final minX = 0.0;
    final maxX = GameConstants.worldWidth - GameConstants.gameWidth;
    
    camera.viewfinder.position = Vector2(
      newPosition.x.clamp(minX, maxX),
      0, // Keep Y fixed
    );
  }
  
  @override
  void onPanEnd(DragEndInfo info) {
    _dragStart = null;
    _cameraStartPosition = null;
  }
  
  @override
  void onPanCancel() {
    _dragStart = null;
    _cameraStartPosition = null;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (gameState.isGameOver) return;

    // Update game state
    gameState.updateCooldowns(dt);
    gameState.addPassiveIncome(dt);

    // Update AI
    _updateAI(dt);

    // Update combat
    _updateCombat(dt);

    // Remove dead/destroyed entities
    _cleanupEntities();

    // Check win/lose conditions
    _checkGameOver();
  }

  void _updateAI(double dt) {
    aiTimer += dt;

    final spawnInterval = GameConstants.aiSpawnIntervals[gameState.difficulty]!;

    if (aiTimer >= spawnInterval) {
      aiTimer = 0;
      _aiSpawnUnit();
    }

    // AI spawns towers occasionally
    if (random.nextDouble() < 0.02 * dt) {
      _aiSpawnTower();
    }
  }

  void _aiSpawnUnit() {
    // Get available units for current era
    final availableUnits = UnitConfigs.configs.values
        .where((config) =>
            config.era == gameState.enemyEra || config.era == Era.stoneAge)
        .toList();

    if (availableUnits.isEmpty) return;

    // Try to spawn a random unit
    for (int i = 0; i < 5; i++) {
      final unitConfig = availableUnits[random.nextInt(availableUnits.length)];

      if (gameState.canAfford(unitConfig.cost, Team.enemy)) {
        spawnUnit(unitConfig.type, Team.enemy);
        break;
      }
    }
  }

  void _aiSpawnTower() {
    // Check if there's space for more towers
    final enemyTowers = towers.where((t) => t.team == Team.enemy).length;
    if (enemyTowers >= 3) return;

    // Get available towers for current era
    final availableTowers = TowerConfigs.configs.values
        .where((config) =>
            config.era == gameState.enemyEra || config.era == Era.stoneAge)
        .toList();

    if (availableTowers.isEmpty) return;

    // Try to spawn a random tower
    for (int i = 0; i < 5; i++) {
      final towerConfig =
          availableTowers[random.nextInt(availableTowers.length)];

      if (gameState.canAfford(towerConfig.cost, Team.enemy)) {
        spawnTower(towerConfig.type, Team.enemy, enemyTowers);
        break;
      }
    }
  }

  void _updateCombat(double dt) {
    // Update units
    for (final unit in List.from(units)) {
      if (unit.isDead()) continue;
      
      // Find target - always refresh to find closest
      unit.target = _findTarget(unit);
      
      if (unit.target != null && !_isInvalidTarget(unit.target!)) {
        final distance = (unit.target!.position - unit.position).length;
        
        if (distance <= unit.config.attackRange) {
          // Within attack range - attack
          unit.isAttacking = true;
          if (unit.canAttack()) {
            _performAttack(unit, unit.target!);
            unit.attack();
          }
        } else {
          // Out of range - move towards target
          unit.isAttacking = false;
        }
      } else {
        // No valid target - keep moving forward
        unit.isAttacking = false;
      }
    }

    // Update towers
    for (final tower in List.from(towers)) {
      if (tower.isDestroyed()) continue;

      // Find target
      if (tower.target == null || _isInvalidTarget(tower.target!)) {
        tower.target = _findTargetForTower(tower);
      }

      if (tower.target != null) {
        final distance = (tower.target!.position - tower.position).length;

        if (distance <= tower.config.attackRange) {
          if (tower.canAttack()) {
            _performAttack(tower, tower.target!);
            tower.attack();
          }
        } else {
          tower.target = null;
        }
      }
    }

    // Update projectiles
    for (final projectile in List.from(projectiles)) {
      if (projectile.hasHit) {
        _handleProjectileHit(projectile);
      }
    }

    // Update special attacks
    for (final attack in List.from(specialAttacks)) {
      if (!attack.hasDealtDamage && attack.lifetime > 0.5) {
        _handleSpecialAttackDamage(attack);
        attack.hasDealtDamage = true;
      }
    }
  }

  PositionComponent? _findTarget(GameUnit unit) {
    final enemyTeam = unit.team == Team.player ? Team.enemy : Team.player;

    PositionComponent? closestTarget;
    double closestDistance = double.infinity;

    // Find closest enemy unit
    for (final enemy in units) {
      if (enemy.team == enemyTeam && !enemy.isDead()) {
        final distance = (enemy.position - unit.position).length;
        if (distance < closestDistance) {
          closestDistance = distance;
          closestTarget = enemy;
        }
      }
    }

    // Find closest enemy tower
    for (final tower in towers) {
      if (tower.team == enemyTeam && !tower.isDestroyed()) {
        final distance = (tower.position - unit.position).length;
        if (distance < closestDistance) {
          closestDistance = distance;
          closestTarget = tower;
        }
      }
    }

    // Find closest enemy base
    final enemyBase = enemyTeam == Team.player ? playerBase : this.enemyBase;
    if (!enemyBase.isDestroyed()) {
      final distance = (enemyBase.position - unit.position).length;
      if (distance < closestDistance) {
        closestDistance = distance;
        closestTarget = enemyBase;
      }
    }

    return closestTarget;
  }

  PositionComponent? _findTargetForTower(GameTower tower) {
    final enemyTeam = tower.team == Team.player ? Team.enemy : Team.player;

    // Find closest enemy unit in range
    GameUnit? closestUnit;
    double closestDistance = double.infinity;

    for (final enemy in units) {
      if (enemy.team == enemyTeam && !enemy.isDead()) {
        final distance = (enemy.position - tower.position).length;
        if (distance < closestDistance &&
            distance <= tower.config.attackRange) {
          closestDistance = distance;
          closestUnit = enemy;
        }
      }
    }

    return closestUnit;
  }

  bool _isInvalidTarget(PositionComponent target) {
    if (target is GameUnit) {
      return target.isDead();
    }
    if (target is GameBase) {
      return target.isDestroyed();
    }
    if (target is GameTower) {
      return target.isDestroyed();
    }
    return false;
  }

  void _performAttack(PositionComponent attacker, PositionComponent target) {
    double damage = 0;
    bool isRanged = false;

    if (attacker is GameUnit) {
      damage = attacker.config.damage;
      isRanged = attacker.config.attackRange > 80;
    } else if (attacker is GameTower) {
      damage = attacker.config.damage;
      isRanged = true;
    }

    if (isRanged) {
      // Create projectile
      final projectile = Projectile(
        team:
            attacker is GameUnit ? attacker.team : (attacker as GameTower).team,
        damage: damage,
        startPosition: attacker.position.clone(),
        targetPosition: target.position.clone(),
      );
      projectiles.add(projectile);
      world.add(projectile);
    } else {
      // Melee attack - instant damage
      _applyDamage(target, damage);
    }
  }

  void _handleProjectileHit(Projectile projectile) {
    // Find target at projectile position
    final enemyTeam = projectile.team == Team.player ? Team.enemy : Team.player;

    // Check units
    for (final unit in units) {
      if (unit.team == enemyTeam && !unit.isDead()) {
        final distance = (unit.position - projectile.position).length;
        if (distance < 20) {
          _applyDamage(unit, projectile.damage);
          return;
        }
      }
    }

    // Check towers
    for (final tower in towers) {
      if (tower.team == enemyTeam && !tower.isDestroyed()) {
        final distance = (tower.position - projectile.position).length;
        if (distance < 30) {
          _applyDamage(tower, projectile.damage);
          return;
        }
      }
    }

    // Check bases
    final targetBase = enemyTeam == Team.player ? playerBase : enemyBase;
    final distance = (targetBase.position - projectile.position).length;
    if (distance < 50) {
      _applyDamage(targetBase, projectile.damage);
    }
  }

  void _applyDamage(PositionComponent target, double damage) {
    if (target is GameUnit) {
      target.takeDamage(damage);
      if (target.isDead()) {
        // Give XP and money to killer team
        final killerTeam =
            target.team == Team.player ? Team.enemy : Team.player;
        gameState.addXP(10, killerTeam);
        gameState.addMoney(target.config.cost ~/ 2, killerTeam);
      }
    } else if (target is GameBase) {
      target.takeDamage(damage);
    } else if (target is GameTower) {
      target.takeDamage(damage);
      if (target.isDestroyed()) {
        final killerTeam =
            target.team == Team.player ? Team.enemy : Team.player;
        gameState.addXP(15, killerTeam);
        gameState.addMoney(target.config.cost ~/ 3, killerTeam);
      }
    }
  }

  void _handleSpecialAttackDamage(SpecialAttack attack) {
    // Damage all enemy units in radius
    for (final unit in units) {
      if (unit.team == Team.enemy && !unit.isDead()) {
        final distance = (unit.position - attack.position).length;
        if (distance < attack.radius) {
          _applyDamage(unit, attack.damage);
        }
      }
    }

    // Damage enemy towers in radius
    for (final tower in towers) {
      if (tower.team == Team.enemy && !tower.isDestroyed()) {
        final distance = (tower.position - attack.position).length;
        if (distance < attack.radius) {
          _applyDamage(tower, attack.damage);
        }
      }
    }

    // Damage enemy base if in range
    final distance = (enemyBase.position - attack.position).length;
    if (distance < attack.radius) {
      _applyDamage(enemyBase, attack.damage * 0.5);
    }
  }

  void _cleanupEntities() {
    // Remove dead units
    units.removeWhere((unit) {
      if (unit.isDead()) {
        world.remove(unit);
        return true;
      }
      return false;
    });

    // Remove destroyed towers
    towers.removeWhere((tower) {
      if (tower.isDestroyed()) {
        world.remove(tower);
        return true;
      }
      return false;
    });

    // Remove finished projectiles
    projectiles.removeWhere((projectile) {
      if (projectile.shouldRemove()) {
        world.remove(projectile);
        return true;
      }
      return false;
    });

    // Remove finished special attacks
    specialAttacks.removeWhere((attack) {
      if (attack.shouldRemove()) {
        world.remove(attack);
        return true;
      }
      return false;
    });
  }

  void _checkGameOver() {
    if (playerBase.isDestroyed()) {
      gameState.setGameOver(Team.enemy);
    } else if (enemyBase.isDestroyed()) {
      gameState.setGameOver(Team.player);
    }
  }

  // Public methods for spawning
  void spawnUnit(UnitType type, Team team) {
    final config = UnitConfigs.configs[type]!;

    if (!gameState.canAfford(config.cost, team)) return;

    // Check era
    if (team == Team.player &&
        config.era == Era.castleAge &&
        gameState.playerEra == Era.stoneAge) return;

    if (team == Team.enemy &&
        config.era == Era.castleAge &&
        gameState.enemyEra == Era.stoneAge) return;

    gameState.spendMoney(config.cost, team);

    final baseX = team == Team.player
        ? GameConstants.playerBaseX + GameConstants.baseWidth + 10
        : GameConstants.enemyBaseX - 40;

    final unit = GameUnit(
      team: team,
      type: type,
      position: Vector2(baseX, GameConstants.groundLevel - 40),
    );

    units.add(unit);
    world.add(unit);
  }

  void spawnTower(TowerType type, Team team, int towerIndex) {
    final config = TowerConfigs.configs[type]!;

    if (!gameState.canAfford(config.cost, team)) return;

    // Check era
    if (team == Team.player &&
        config.era == Era.castleAge &&
        gameState.playerEra == Era.stoneAge) return;

    if (team == Team.enemy &&
        config.era == Era.castleAge &&
        gameState.enemyEra == Era.stoneAge) return;

    if (towerIndex >= GameConstants.towerOffsetsY.length) return;

    gameState.spendMoney(config.cost, team);

    final baseX = team == Team.player
        ? GameConstants.playerBaseX
        : GameConstants.enemyBaseX;

    final tower = GameTower(
      team: team,
      type: type,
      position: Vector2(
        baseX + (team == Team.player ? -50 : GameConstants.baseWidth + 10),
        GameConstants.baseY + GameConstants.towerOffsetsY[towerIndex],
      ),
    );

    towers.add(tower);
    world.add(tower);
  }

  void useSpecialAttack(SpecialAttackType type) {
    if (type == SpecialAttackType.rainingRocks) {
      if (!gameState.canUseRainingRocks()) return;
      gameState.useRainingRocks();

      final attack = SpecialAttack(
        type: type,
        damage: 50,
        radius: 100,
        targetPosition: Vector2(
          GameConstants.enemyBaseX - 100,
          GameConstants.groundLevel - 50,
        ),
      );

      specialAttacks.add(attack);
      world.add(attack);
    } else if (type == SpecialAttackType.artilleryStrike) {
      if (!gameState.canUseArtillery()) return;
      gameState.useArtillery();

      final attack = SpecialAttack(
        type: type,
        damage: 80,
        radius: 120,
        targetPosition: Vector2(
          GameConstants.enemyBaseX,
          GameConstants.baseY,
        ),
      );

      specialAttacks.add(attack);
      world.add(attack);
    }
  }
}
