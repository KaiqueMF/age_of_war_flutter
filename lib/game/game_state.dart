import 'package:flutter/foundation.dart';
import '../models/game_enums.dart';
import '../utils/game_constants.dart';

class GameState extends ChangeNotifier {
  // Player resources
  int _playerMoney = GameConstants.startingMoney;
  int _playerXP = GameConstants.startingXP;
  Era _playerEra = Era.stoneAge;
  
  // Enemy resources
  int _enemyMoney = GameConstants.startingMoney;
  int _enemyXP = GameConstants.startingXP;
  Era _enemyEra = Era.stoneAge;
  
  // Special attacks cooldown
  double _rainingRocksCooldown = 0;
  double _artilleryCooldown = 0;
  
  // Difficulty
  Difficulty _difficulty = Difficulty.medium;
  
  // Game state
  bool _isGameOver = false;
  Team? _winner;
  
  // Getters
  int get playerMoney => _playerMoney;
  int get playerXP => _playerXP;
  Era get playerEra => _playerEra;
  
  int get enemyMoney => _enemyMoney;
  int get enemyXP => _enemyXP;
  Era get enemyEra => _enemyEra;
  
  double get rainingRocksCooldown => _rainingRocksCooldown;
  double get artilleryCooldown => _artilleryCooldown;
  
  Difficulty get difficulty => _difficulty;
  
  bool get isGameOver => _isGameOver;
  Team? get winner => _winner;
  
  // Money management
  bool canAfford(int cost, Team team) {
    if (team == Team.player) {
      return _playerMoney >= cost;
    } else {
      return _enemyMoney >= cost;
    }
  }
  
  void spendMoney(int cost, Team team) {
    if (team == Team.player) {
      _playerMoney -= cost;
    } else {
      _enemyMoney -= cost;
    }
    notifyListeners();
  }
  
  void addMoney(int amount, Team team) {
    if (team == Team.player) {
      _playerMoney += amount;
    } else {
      _enemyMoney += amount;
    }
    notifyListeners();
  }
  
  // XP and Era management
  void addXP(int amount, Team team) {
    if (team == Team.player) {
      _playerXP += amount;
      if (_playerXP >= GameConstants.xpToLevelUp && _playerEra == Era.stoneAge) {
        _playerEra = Era.castleAge;
        notifyListeners();
      }
    } else {
      _enemyXP += amount;
      if (_enemyXP >= GameConstants.xpToLevelUp && _enemyEra == Era.stoneAge) {
        _enemyEra = Era.castleAge;
      }
    }
    notifyListeners();
  }
  
  // Special attack cooldowns
  void updateCooldowns(double dt) {
    if (_rainingRocksCooldown > 0) {
      _rainingRocksCooldown -= dt;
      if (_rainingRocksCooldown < 0) _rainingRocksCooldown = 0;
    }
    if (_artilleryCooldown > 0) {
      _artilleryCooldown -= dt;
      if (_artilleryCooldown < 0) _artilleryCooldown = 0;
    }
  }
  
  bool canUseRainingRocks() {
    return _rainingRocksCooldown == 0 && 
           _playerMoney >= GameConstants.rainingRocksCost;
  }
  
  bool canUseArtillery() {
    return _artilleryCooldown == 0 && 
           _playerMoney >= GameConstants.artilleryStrikeCost &&
           _playerEra == Era.castleAge;
  }
  
  void useRainingRocks() {
    if (canUseRainingRocks()) {
      _playerMoney -= GameConstants.rainingRocksCost;
      _rainingRocksCooldown = GameConstants.specialAttackCooldown.toDouble();
      notifyListeners();
    }
  }
  
  void useArtillery() {
    if (canUseArtillery()) {
      _playerMoney -= GameConstants.artilleryStrikeCost;
      _artilleryCooldown = GameConstants.specialAttackCooldown.toDouble();
      notifyListeners();
    }
  }
  
  // Difficulty
  void setDifficulty(Difficulty difficulty) {
    _difficulty = difficulty;
    notifyListeners();
  }
  
  // Game over
  void setGameOver(Team winner) {
    _isGameOver = true;
    _winner = winner;
    notifyListeners();
  }
  
  // Reset
  void reset() {
    _playerMoney = GameConstants.startingMoney;
    _playerXP = GameConstants.startingXP;
    _playerEra = Era.stoneAge;
    
    _enemyMoney = GameConstants.startingMoney;
    _enemyXP = GameConstants.startingXP;
    _enemyEra = Era.stoneAge;
    
    _rainingRocksCooldown = 0;
    _artilleryCooldown = 0;
    
    _isGameOver = false;
    _winner = null;
    
    notifyListeners();
  }
  
  // Passive income
  void addPassiveIncome(double dt) {
    // Players gain money over time
    final moneyPerSecond = 5;
    _playerMoney += (moneyPerSecond * dt).round();
    _enemyMoney += (moneyPerSecond * dt * 
                    GameConstants.aiMoneyMultipliers[_difficulty]!).round();
  }
}
