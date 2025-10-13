import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../../models/game_enums.dart';
import '../../utils/game_constants.dart';

class GameBase extends PositionComponent {
  final Team team;
  double health;
  final double maxHealth = GameConstants.baseMaxHealth;
  
  GameBase({
    required this.team,
    required Vector2 position,
  }) : health = GameConstants.baseMaxHealth,
       super(
         position: position,
         size: Vector2(GameConstants.baseWidth, GameConstants.baseHeight),
       );
  
  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    // Draw base
    final baseColor = team == Team.player 
        ? GameConstants.playerColor 
        : GameConstants.enemyColor;
    
    final paint = Paint()
      ..color = baseColor
      ..style = PaintingStyle.fill;
    
    // Draw base body (rectangle)
    canvas.drawRect(
      Rect.fromLTWH(0, size.y * 0.3, size.x, size.y * 0.7),
      paint,
    );
    
    // Draw base roof (triangle)
    final path = Path()
      ..moveTo(0, size.y * 0.3)
      ..lineTo(size.x / 2, 0)
      ..lineTo(size.x, size.y * 0.3)
      ..close();
    
    canvas.drawPath(path, paint);
    
    // Draw health bar
    _drawHealthBar(canvas);
  }
  
  void _drawHealthBar(Canvas canvas) {
    final barWidth = size.x;
    final barHeight = 8.0;
    final barY = -15.0;
    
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
    
    final healthWidth = (health / maxHealth) * barWidth;
    canvas.drawRect(
      Rect.fromLTWH(0, barY, healthWidth, barHeight),
      healthPaint,
    );
    
    // Border
    final borderPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    
    canvas.drawRect(
      Rect.fromLTWH(0, barY, barWidth, barHeight),
      borderPaint,
    );
  }
  
  void takeDamage(double damage) {
    health -= damage;
    if (health < 0) health = 0;
  }
  
  bool isDestroyed() {
    return health <= 0;
  }
}
