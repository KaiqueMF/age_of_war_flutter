import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import '../../models/game_enums.dart';
import '../../models/unit_config.dart';
import '../../models/tower_config.dart';
import '../../game/age_of_war_game.dart';
import '../../game/game_state.dart';
import '../menu/main_menu_screen.dart';
import 'game_ui_overlay.dart';

class GameScreen extends StatefulWidget {
  final Difficulty difficulty;
  
  const GameScreen({super.key, required this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameState gameState;
  late AgeOfWarGame game;
  
  @override
  void initState() {
    super.initState();
    gameState = GameState();
    gameState.setDifficulty(widget.difficulty);
    game = AgeOfWarGame(gameState: gameState);
    
    // Listen to game state changes
    gameState.addListener(_onGameStateChanged);
  }
  
  @override
  void dispose() {
    gameState.removeListener(_onGameStateChanged);
    super.dispose();
  }
  
  void _onGameStateChanged() {
    if (gameState.isGameOver) {
      _showGameOverDialog();
    }
    setState(() {});
  }
  
  void _showGameOverDialog() {
    final isVictory = gameState.winner == Team.player;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          isVictory ? '🎉 VICTORY!' : '💀 DEFEAT',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: isVictory ? Colors.green : Colors.red,
          ),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isVictory 
                  ? 'You have conquered the enemy!'
                  : 'Your base has been destroyed!',
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            if (!isVictory)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.yellow.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.orange, width: 2),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.ads_click, size: 48, color: Colors.orange),
                    SizedBox(height: 10),
                    Text(
                      'Watch an ad to continue?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '(Mock Ad - Not Implemented)',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
          ],
        ),
        actions: [
          if (!isVictory)
            TextButton.icon(
              onPressed: () {
                Navigator.pop(context);
                _showAdMock();
              },
              icon: const Icon(Icons.play_circle_outline),
              label: const Text('Watch Ad'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.orange,
              ),
            ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _restartGame();
            },
            child: const Text('Play Again'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const MainMenuScreen(),
                ),
              );
            },
            child: const Text('Main Menu'),
          ),
        ],
      ),
    );
  }
  
  void _showAdMock() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            const Text('Loading Ad...'),
            const SizedBox(height: 10),
            Text(
              'This is a mock ad placeholder',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
    
    // Simulate ad loading
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Ad Mock'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.tv, size: 64),
              SizedBox(height: 20),
              Text('Your advertisement would play here'),
              SizedBox(height: 10),
              Text(
                'In production, integrate AdMob or similar',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        ),
      );
    });
  }
  
  void _restartGame() {
    setState(() {
      gameState.reset();
      game = AgeOfWarGame(gameState: gameState);
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Game view
          GameWidget(game: game),
          
          // UI Overlay
          GameUIOverlay(
            gameState: gameState,
            game: game,
            onBack: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const MainMenuScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
