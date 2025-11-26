import 'package:flutter/material.dart';
import 'package:week8/EXERCISE-4/database/jokes.dart';
import 'package:week8/EXERCISE-4/ui/favorite_card.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(const JokesApp());

class JokesApp extends StatefulWidget {
  const JokesApp({super.key});

  @override
  State<JokesApp> createState() => _JokesAppState();
}

class _JokesAppState extends State<JokesApp> {
  int? favoriteIndex;

  void setFavorite(int index) {
    setState(() {
      if (favoriteIndex == index) {
        favoriteIndex = null;
      } else {
        favoriteIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              for (int i = 0; i < jokesData.length; i++)
                FavoriteCard(
                  title: jokesData[i]['title']!,
                  description: jokesData[i]['description']!,
                  isFavorite: favoriteIndex == i,
                  onFavoriteClick: () => setFavorite(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
