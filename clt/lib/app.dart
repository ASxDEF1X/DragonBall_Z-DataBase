import 'package:flutter/material.dart';

import 'data/characters_repository.dart';
import 'presentation/characters_page.dart';

class DragonBallApp extends StatelessWidget {
  const DragonBallApp({super.key, this.repository});

  final CharactersRepository? repository;

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF080B11);
    const orange = Color(0xFFFFA800);

    return MaterialApp(
      title: 'Dragon Ball Heroes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: orange,
          brightness: Brightness.dark,
          surface: const Color(0xFF151A22),
        ),
        textTheme: const TextTheme(
          displayMedium: TextStyle(
            fontSize: 42,
            height: 0.94,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.8,
          ),
          headlineSmall: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
          titleMedium: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      home: CharactersPage(repository: repository ?? DioCharactersRepository()),
    );
  }
}
