import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../../models/game_enums.dart';
import '../../models/unit_config.dart';
import '../../utils/game_constants.dart';

class GameUnit extends PositionComponent {
  final Team team;
  final UnitType type;
  final UnitConfig config;
  
  double health;
  double attackTimer = 0;
  bool isAttacking = false;
  PositionComponent? target;
  
  GameUnit({
    required this.team,
    required this.type,
    required Vector2 position,
  }) : config = UnitConfigs.configs[type]!,
       health = UnitConfigs.configs[type]!.health,
       super(
         position: position,
         size: Vector2(30, 40),
       );
  
  @override
  void update(double dt) {
    super.update(dt);
    
    // Update attack timer
    if (attackTimer > 0) {
      attackTimer -= dt;
    }
    
    // Move if not attacking or if target is out of range
    if (!isAttacking) {
      if (target != null) {
        // Move towards target
        _moveTowardsTarget(dt);
      } else {
        // Move forward in team direction
        _move(dt);
      }
    }
  }
  
  void _move(double dt) {
    final direction = team == Team.player ? 1 : -1;
    position.x += config.speed * direction * dt;
  }
  
  void _moveTowardsTarget(double dt) {
    if (target == null) {
      _move(dt);
      return;
    }
    
    final targetPos = target!.position;
    final distance = (targetPos - position).length;
    
    // If within attack range, stop moving
    if (distance <= config.attackRange) {
      return;
    }
    
    // Move towards target
    final direction = (targetPos - position).normalized();
    position.x += direction.x * config.speed * dt;
  }
  
  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    // Get unit color
    Color unitColor;
    if (config.era == Era.stoneAge) {
      unitColor = GameConstants.stoneAgeUnitColors[type.toString().split('.').last] 
                  ?? Colors.brown;
    } else {
      unitColor = GameConstants.castleAgeUnitColors[type.toString().split('.').last] 
                  ?? Colors.grey;
    }
    
    // Apply team tint
    if (team == Team.enemy) {
      unitColor = Color.lerp(unitColor, Colors.red, 0.3)!;
    } else {
      unitColor = Color.lerp(unitColor, Colors.blue, 0.3)!;
    }
    
    final paint = Paint()
      ..color = unitColor
      ..style = PaintingStyle.fill;
    
    // Draw unit body (oval/ellipse for body)
    canvas.drawOval(
      Rect.fromLTWH(5, 10, size.x - 10, size.y - 15),
      paint,
    );
    
    // Draw head (circle)
    canvas.drawCircle(
      Offset(size.x / 2, 8),
      6,
      paint,
    );
    
    // Draw weapon indicator (based on type)
    _drawWeapon(canvas, unitColor);
    
    // Draw health bar
    _drawHealthBar(canvas);
  }
  
  void _drawWeapon(Canvas canvas, Color baseColor) {
    final weaponPaint = Paint()
      ..color = baseColor.withOpacity(0.7)
      ..style = PaintingStyle.fill;
    
    // Different weapon shapes based on unit type
    if (config.attackRange > 80) {
      // Ranged unit - draw small circle as projectile indicator
      canvas.drawCircle(
        Offset(team == Team.player ? size.x - 3 : 3, size.y / 2),
        3,
        weaponPaint,
      );
    } else {
      // Melee unit - draw line as weapon
      final weaponStart = team == Team.player 
          ? Offset(size.x - 5, size.y / 2)
          : Offset(5, size.y / 2);
      final weaponEnd = team == Team.player
          ? Offset(size.x + 5, size.y / 2 - 5)
          : Offset(-5, size.y / 2 - 5);
      
      canvas.drawLine(
        weaponStart,
        weaponEnd,
        Paint()
          ..color = Colors.black
          ..strokeWidth = 2,
      );
    }
  }
  
  void _drawHealthBar(Canvas canvas) {
    final barWidth = size.x;
    final barHeight = 4.0;
    final barY = -6.0;
    
    // Background (red)
    final bgPaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(
      Rect.fromLTWH(0, barY, barWidth, barHeight),
      bgPaint,
    );
    
    // Health (green)
    final healthPaint = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.fill;
    
    final healthWidth = (health / config.health) * barWidth;
    canvas.drawRect(
      Rect.fromLTWH(0, barY, healthWidth, barHeight),
      healthPaint,
    );
  }
  
  void takeDamage(double damage) {
    health -= damage;
    if (health < 0) health = 0;
  }
  
  bool isDead() {
    return health <= 0;
  }
  
  bool canAttack() {
    return attackTimer <= 0;
  }
  
  void attack() {
    attackTimer = 1.0 / config.attackSpeed;
  }
}
