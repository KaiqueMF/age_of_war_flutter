import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../../models/game_enums.dart';

class Projectile extends PositionComponent {
  final Team team;
  final double damage;
  final Vector2 targetPosition;
  final double speed = 200;
  
  bool hasHit = false;
  
  Projectile({
    required this.team,
    required this.damage,
    required Vector2 startPosition,
    required this.targetPosition,
  }) : super(
         position: startPosition,
         size: Vector2(8, 8),
       );
  
  @override
  void update(double dt) {
    super.update(dt);
    
    if (hasHit) return;
    
    // Move towards target
    final direction = (targetPosition - position).normalized();
    position += direction * speed * dt;
    
    // Check if reached target
    final distance = position.distanceTo(targetPosition);
    if (distance < 10) {
      hasHit = true;
    }
  }
  
  @override
  void render(Canvas canvas) {
    if (hasHit) return;
    
    super.render(canvas);
    
    final color = team == Team.player ? Colors.blue : Colors.red;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    
    // Draw projectile as circle
    canvas.drawCircle(
      Offset(size.x / 2, size.y / 2),
      size.x / 2,
      paint,
    );
  }
  
  bool shouldRemove() {
    return hasHit;
  }
}
