import 'package:flutter/material.dart';
import '../../game/game_state.dart';
import '../../game/age_of_war_game.dart';
import '../../models/game_enums.dart';
import '../../models/unit_config.dart';
import '../../models/tower_config.dart';
import '../../utils/game_constants.dart';

class GameUIOverlay extends StatefulWidget {
  final GameState gameState;
  final AgeOfWarGame game;
  final VoidCallback onBack;
  
  const GameUIOverlay({
    super.key,
    required this.gameState,
    required this.game,
    required this.onBack,
  });

  @override
  State<GameUIOverlay> createState() => _GameUIOverlayState();
}

class _GameUIOverlayState extends State<GameUIOverlay> {
  bool showTowerMenu = false;
  
  @override
  void initState() {
    super.initState();
    widget.gameState.addListener(_onUpdate);
  }
  
  @override
  void dispose() {
    widget.gameState.removeListener(_onUpdate);
    super.dispose();
  }
  
  void _onUpdate() {
    setState(() {});
  }
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Top bar
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _buildTopBar(),
        ),
        
        // Bottom controls
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: _buildBottomControls(),
        ),
        
        // Back button
        Positioned(
          top: 10,
          left: 10,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 32),
            onPressed: widget.onBack,
          ),
        ),
      ],
    );
  }
  
  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.7),
            Colors.black.withOpacity(0.3),
            Colors.transparent,
          ],
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatCard(
              icon: Icons.monetization_on,
              label: 'Money',
              value: '\$${widget.gameState.playerMoney}',
              color: Colors.yellow,
            ),
            _buildStatCard(
              icon: Icons.stars,
              label: 'XP',
              value: '${widget.gameState.playerXP}/${GameConstants.xpToLevelUp}',
              color: Colors.purple,
            ),
            _buildStatCard(
              icon: Icons.castle,
              label: 'Era',
              value: widget.gameState.playerEra == Era.stoneAge 
                  ? 'Stone' 
                  : 'Castle',
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.black.withOpacity(0.8),
            Colors.black.withOpacity(0.4),
            Colors.transparent,
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Special attacks
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSpecialAttackButton(
                  icon: Icons.wb_cloudy,
                  label: 'Raining Rocks',
                  cost: GameConstants.rainingRocksCost,
                  cooldown: widget.gameState.rainingRocksCooldown,
                  canUse: widget.gameState.canUseRainingRocks(),
                  onPressed: () {
                    widget.game.useSpecialAttack(SpecialAttackType.rainingRocks);
                  },
                ),
                const SizedBox(width: 10),
                _buildSpecialAttackButton(
                  icon: Icons.rocket_launch,
                  label: 'Artillery',
                  cost: GameConstants.artilleryStrikeCost,
                  cooldown: widget.gameState.artilleryCooldown,
                  canUse: widget.gameState.canUseArtillery(),
                  onPressed: () {
                    widget.game.useSpecialAttack(SpecialAttackType.artilleryStrike);
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            
            // Units
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _buildUnitButtons(),
              ),
            ),
            const SizedBox(height: 10),
            
            // Tower button
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  showTowerMenu = !showTowerMenu;
                });
              },
              icon: const Icon(Icons.tower),
              label: Text(showTowerMenu ? 'Hide Towers' : 'Build Tower'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown.shade700,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            
            // Tower menu
            if (showTowerMenu) ...[
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _buildTowerButtons(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
  
  Widget _buildSpecialAttackButton({
    required IconData icon,
    required String label,
    required int cost,
    required double cooldown,
    required bool canUse,
    required VoidCallback onPressed,
  }) {
    return Opacity(
      opacity: canUse ? 1.0 : 0.5,
      child: ElevatedButton(
        onPressed: canUse ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red.shade700,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 10),
            ),
            Text(
              cooldown > 0 ? '${cooldown.toInt()}s' : '\$$cost',
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
  
  List<Widget> _buildUnitButtons() {
    final units = UnitConfigs.configs.values
        .where((config) => 
            config.era == Era.stoneAge ||
            (config.era == widget.gameState.playerEra))
        .toList();
    
    return units.map((config) {
      final canAfford = widget.gameState.canAfford(config.cost, Team.player);
      final canSpawn = config.era == Era.stoneAge || 
                       widget.gameState.playerEra == Era.castleAge;
      
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Opacity(
          opacity: canAfford && canSpawn ? 1.0 : 0.5,
          child: ElevatedButton(
            onPressed: canAfford && canSpawn
                ? () => widget.game.spawnUnit(config.type, Team.player)
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: _getUnitColor(config),
              padding: const EdgeInsets.all(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  config.name,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${config.cost}',
                  style: const TextStyle(fontSize: 10),
                ),
                Text(
                  '❤️${config.health.toInt()}',
                  style: const TextStyle(fontSize: 9),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();
  }
  
  List<Widget> _buildTowerButtons() {
    final towers = TowerConfigs.configs.values
        .where((config) => 
            config.era == Era.stoneAge ||
            (config.era == widget.gameState.playerEra))
        .toList();
    
    return towers.map((config) {
      final canAfford = widget.gameState.canAfford(config.cost, Team.player);
      final canSpawn = config.era == Era.stoneAge || 
                       widget.gameState.playerEra == Era.castleAge;
      
      // Count player towers
      final playerTowers = widget.game.towers
          .where((t) => t.team == Team.player)
          .length;
      
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Opacity(
          opacity: canAfford && canSpawn && playerTowers < 3 ? 1.0 : 0.5,
          child: ElevatedButton(
            onPressed: canAfford && canSpawn && playerTowers < 3
                ? () => widget.game.spawnTower(config.type, Team.player, playerTowers)
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: _getTowerColor(config),
              padding: const EdgeInsets.all(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.tower, size: 20),
                const SizedBox(height: 4),
                Text(
                  config.name,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '\$${config.cost}',
                  style: const TextStyle(fontSize: 9),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();
  }
  
  Color _getUnitColor(UnitConfig config) {
    if (config.era == Era.stoneAge) {
      return Colors.brown.shade600;
    } else {
      return Colors.blue.shade700;
    }
  }
  
  Color _getTowerColor(TowerConfig config) {
    if (config.era == Era.stoneAge) {
      return Colors.brown.shade800;
    } else {
      return Colors.grey.shade700;
    }
  }
}
