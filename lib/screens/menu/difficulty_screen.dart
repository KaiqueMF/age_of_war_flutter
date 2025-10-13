
import 'package:flutter/material.dart';
import '../../models/game_enums.dart';
import '../game/game_screen.dart';

class DifficultyScreen extends StatelessWidget {
  const DifficultyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Difficulty'),
        backgroundColor: Colors.brown.shade800,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.brown.shade700,
              Colors.brown.shade500,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Choose Your Challenge',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 60),
              
              _DifficultyButton(
                text: 'EASY',
                description: 'Relaxed pace, more resources',
                color: Colors.green,
                difficulty: Difficulty.easy,
              ),
              const SizedBox(height: 20),
              
              _DifficultyButton(
                text: 'MEDIUM',
                description: 'Balanced challenge',
                color: Colors.orange,
                difficulty: Difficulty.medium,
              ),
              const SizedBox(height: 20),
              
              _DifficultyButton(
                text: 'HARD',
                description: 'Fast-paced, intense battle',
                color: Colors.red,
                difficulty: Difficulty.hard,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DifficultyButton extends StatelessWidget {
  final String text;
  final String description;
  final Color color;
  final Difficulty difficulty;
  
  const _DifficultyButton({
    required this.text,
    required this.description,
    required this.color,
    required this.difficulty,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => GameScreen(difficulty: difficulty),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        minimumSize: const Size(350, 80),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 8,
      ),
      child: Column(
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
