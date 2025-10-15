
import 'package:flutter/material.dart';
import '../models/game_enums.dart';

class GameConstants {
  // Screen dimensions
  static const double gameWidth = 800;
  static const double gameHeight = 600;
  
  // World dimensions (larger than screen for scrolling)
  static const double worldWidth = 2400; // 3x screen width for more battlefield space
  static const double worldHeight = 600;
  
  // Base properties
  static const double baseWidth = 80;
  static const double baseHeight = 120;
  static const double baseMaxHealth = 1000;
  
  // Base positions (spread across the larger world)
  static const double playerBaseX = 100;
  static const double enemyBaseX = worldWidth - 100 - baseWidth;
  static const double baseY = gameHeight - baseHeight - 50;
  
  // Tower positions (relative to base)
  static const List<double> towerOffsetsY = [-140, -80, -20];
  
  // Game mechanics
  static const double groundLevel = gameHeight - 50;
  static const int startingMoney = 200;
  static const int startingXP = 0;
  static const int xpToLevelUp = 500;
  
  // Special attacks
  static const int rainingRocksCost = 150;
  static const int artilleryStrikeCost = 200;
  static const int specialAttackCooldown = 30; // seconds
  
  // Colors por Era
  static const Map<Era, Color> eraColors = {
    Era.stoneAge: Color(0xFF8B4513), // Brown
    Era.castleAge: Color(0xFF696969), // Dark Gray
  };
  
  // Colors por Team
  static const Color playerColor = Color(0xFF0000FF); // Blue
  static const Color enemyColor = Color(0xFFFF0000); // Red
  
  // Unit colors por tipo (Stone Age)
  static const Map<String, Color> stoneAgeUnitColors = {
    'clubman': Color(0xFFA0522D), // Sienna
    'slinger': Color(0xFFCD853F), // Peru
    'dino': Color(0xFF228B22), // ForestGreen
    'caveman': Color(0xFF8B4513), // SaddleBrown
  };
  
  // Unit colors por tipo (Castle Age)
  static const Map<String, Color> castleAgeUnitColors = {
    'swordsman': Color(0xFF4682B4), // SteelBlue
    'archer': Color(0xFF2E8B57), // SeaGreen
    'knight': Color(0xFF483D8B), // DarkSlateBlue
    'catapult': Color(0xFF556B2F), // DarkOliveGreen
    'pikeman': Color(0xFF6B8E23), // OliveDrab
  };
  
  // Tower colors por tipo (Stone Age)
  static const Map<String, Color> stoneAgeTowerColors = {
    'rockThrower': Color(0xFF8B7355), // BurlyWood dark
    'woodenSpikes': Color(0xFFDEB887), // BurlyWood
    'stoneWall': Color(0xFF778899), // LightSlateGray
  };
  
  // Tower colors por tipo (Castle Age)
  static const Map<String, Color> castleAgeTowerColors = {
    'arrowTower': Color(0xFF708090), // SlateGray
    'cannonTower': Color(0xFF2F4F4F), // DarkSlateGray
    'stoneFortress': Color(0xFF696969), // DimGray
    'guardTower': Color(0xFF808080), // Gray
  };
  
  // AI difficulty settings
  static const Map<Difficulty, double> aiSpawnIntervals = {
    Difficulty.easy: 8.0,
    Difficulty.medium: 5.0,
    Difficulty.hard: 3.0,
  };
  
  static const Map<Difficulty, double> aiMoneyMultipliers = {
    Difficulty.easy: 0.8,
    Difficulty.medium: 1.0,
    Difficulty.hard: 1.3,
  };
}
