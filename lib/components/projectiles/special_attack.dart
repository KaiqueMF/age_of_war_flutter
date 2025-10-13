import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../../models/game_enums.dart';

class SpecialAttack extends PositionComponent {
  final SpecialAttackType type;
  final double damage;
  final double radius;
  
  double lifetime = 0;
  final double maxLifetime = 2.0;
  bool hasDealtDamage = false;
  
  SpecialAttack({
    required this.type,
    required this.damage,
    required this.radius,
    required Vector2 targetPosition,
  }) : super(
         position: targetPosition,
         size: Vector2(radius * 2, radius * 2),
       );
  
  @override
  void update(double dt) {
    super.update(dt);
    
    lifetime += dt;
  }
  
  @override
  void render(Canvas canvas) {
    super.render(canvas);
    
    final progress = lifetime / maxLifetime;
    final alpha = (255 * (1 - progress)).toInt().clamp(0, 255);
    
    Color color;
    if (type == SpecialAttackType.rainingRocks) {
      color = Colors.brown.withAlpha(alpha);
    } else {
      color = Colors.orange.withAlpha(alpha);
    }
    
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    
    // Draw explosion effect
    final currentRadius = radius * (0.5 + progress * 0.5);
    canvas.drawCircle(
      Offset(size.x / 2, size.y / 2),
      currentRadius,
      paint,
    );
    
    // Draw particles
    if (type == SpecialAttackType.rainingRocks) {
      _drawRocks(canvas, progress, alpha);
    } else {
      _drawExplosion(canvas, progress, alpha);
    }
  }
  
  void _drawRocks(Canvas canvas, double progress, int alpha) {
    final rockPaint = Paint()
      ..color = Colors.grey.withAlpha(alpha)
      ..style = PaintingStyle.fill;
    
    // Draw several small rocks falling
    for (int i = 0; i < 8; i++) {
      final angle = (i / 8) * 3.14159 * 2;
      final distance = radius * 0.7 * progress;
      final x = size.x / 2 + distance * cos(angle);
      final y = size.y / 2 + distance * sin(angle);
      
      canvas.drawCircle(
        Offset(x, y),
        5,
        rockPaint,
      );
    }
  }
  
  void _drawExplosion(Canvas canvas, double progress, int alpha) {
    final explosionPaint = Paint()
      ..color = Colors.red.withAlpha(alpha)
      ..style = PaintingStyle.fill;
    
    // Draw explosion rays
    for (int i = 0; i < 12; i++) {
      final angle = (i / 12) * 3.14159 * 2;
      final distance = radius * progress;
      final x = size.x / 2 + distance * cos(angle);
      final y = size.y / 2 + distance * sin(angle);
      
      canvas.drawCircle(
        Offset(x, y),
        8 * (1 - progress),
        explosionPaint,
      );
    }
  }
  
  bool shouldRemove() {
    return lifetime >= maxLifetime;
  }
  
  double cos(double radians) => (radians * 180 / 3.14159).toString().contains('-') 
                                 ? -1 * (1 - (radians % 1.5708)) 
                                 : (1 - (radians % 1.5708));
  
  double sin(double radians) => cos(radians - 1.5708);
}
