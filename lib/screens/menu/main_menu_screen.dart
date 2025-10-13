
import 'package:flutter/material.dart';
import '../menu/difficulty_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.brown.shade800,
              Colors.brown.shade600,
              Colors.orange.shade900,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Title
                const Text(
                  'AGE OF WAR',
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black,
                        offset: Offset(3, 3),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'FLUTTER EDITION',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 80),
                
                // Play Button
                _MenuButton(
                  text: 'PLAY',
                  icon: Icons.play_arrow,
                  color: Colors.green,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DifficultyScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                
                // How to Play Button
                _MenuButton(
                  text: 'HOW TO PLAY',
                  icon: Icons.help_outline,
                  color: Colors.blue,
                  onPressed: () {
                    _showHowToPlay(context);
                  },
                ),
                const SizedBox(height: 20),
                
                // About Button
                _MenuButton(
                  text: 'ABOUT',
                  icon: Icons.info_outline,
                  color: Colors.orange,
                  onPressed: () {
                    _showAbout(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  void _showHowToPlay(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('How to Play'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('🎯 OBJETIVO:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Destrua a base inimiga antes que destruam a sua!\n'),
              
              Text('⚔️ UNIDADES:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Crie unidades para atacar o inimigo. Cada unidade tem custo, vida e dano diferentes.\n'),
              
              Text('🏰 TORRES:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Construa torres de defesa para proteger sua base.\n'),
              
              Text('💰 ECONOMIA:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Ganhe dinheiro automaticamente e ao destruir unidades inimigas.\n'),
              
              Text('⭐ EXPERIÊNCIA:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Ganhe XP para desbloquear a próxima era com unidades mais fortes!\n'),
              
              Text('💥 ATAQUES ESPECIAIS:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Use Raining Rocks (Stone Age) ou Artillery Strike (Castle Age) para causar dano em área!'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  
  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About'),
        content: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Age of War - Flutter Edition\n',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Versão: 1.0.0\n'),
            Text('Desenvolvido com Flutter Flame\n'),
            Text('Um jogo de estratégia épico onde você defende sua base e evolui através das eras!\n'),
            Text('Eras implementadas:'),
            Text('• Stone Age'),
            Text('• Castle Age'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  
  const _MenuButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 32),
      label: Text(
        text,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        minimumSize: const Size(300, 70),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 8,
      ),
    );
  }
}
