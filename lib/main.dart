import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/menu/main_menu_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set landscape orientation only
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  
  runApp(const AgeOfWarApp());
}

class AgeOfWarApp extends StatelessWidget {
  const AgeOfWarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Age of War',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MainMenuScreen(),
    );
  }
}
