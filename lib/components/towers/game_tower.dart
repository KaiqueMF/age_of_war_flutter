import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../../models/game_enums.dart';
import '../../models/tower_config.dart';
import '../../utils/game_constants.dart';

class GameTower extends PositionComponent {
  final Team team;
  final TowerType type;
  final TowerConfig config;
  
  double health;
  double attackTimer = 0;
  PositionComponent? target;
  
  GameTower({
    required this.team,
    required this.type,
    required Vector2 position,
  }) : config = TowerConfigs.configs[type]!,
       health = TowerConfigs.configs[type]!.health,
       super(
         position: position,
         size: Vector2(40, 50),
       );
  
  @override
  void update(double dt) {
    super.update(dt);
    
    // Update attack timer
    if (attackTimer > 0) {
      attackTimer -= dt;
    }
  }
  
  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    // Get tower color
    Color towerColor;
    if (config.era == Era.stoneAge) {
      towerColor = GameConstants.stoneAgeTowerColors[type.toString().split('.').last] 
                   ?? Colors.brown;
    } else {
      towerColor = GameConstants.castleAgeTowerColors[type.toString().split('.').last] 
                   ?? Colors.grey;
    }
    
    // Apply team tint
    if (team == Team.enemy) {
      towerColor = Color.lerp(towerColor, Colors.red, 0.2)!;
    } else {
      towerColor = Color.lerp(towerColor, Colors.blue, 0.2)!;
    }
    
    final paint = Paint()
      ..color = towerColor
      ..style = PaintingStyle.fill;
    
    // Draw tower base (rectangle)
    canvas.drawRect(
      Rect.fromLTWH(5, size.y * 0.4, size.x - 10, size.y * 0.6),
      paint,
    );
    
    // Draw tower top (triangle or circle based on type)
    if (config.era == Era.stoneAge) {
      // Stone age - draw triangle top
      final path = Path()
        ..moveTo(5, size.y * 0.4)
        ..lineTo(size.x / 2, 0)
        ..lineTo(size.x - 5, size.y * 0.4)
        ..close();
      canvas.drawPath(path, paint);
    } else {
      // Castle age - draw circle top
      canvas.drawCircle(
        Offset(size.x / 2, size.y * 0.2),
        size.x * 0.4,
        paint,
      );
    }
    
    // Draw windows/details
    final detailPaint = Paint()
      ..color = Colors.black.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(
      Rect.fromLTWH(size.x / 2 - 5, size.y * 0.5, 10, 15),
      detailPaint,
    );
    
    // Draw health bar
    _drawHealthBar(canvas);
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
  
  bool isDestroyed() {
    return health <= 0;
  }
  
  bool canAttack() {
    return attackTimer <= 0;
  }
  
  void attack() {
    attackTimer = 1.0 / config.attackSpeed;
  }
}
