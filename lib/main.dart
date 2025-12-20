import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyGameListApp());

class Game {
  final String title, genre, emoji;
  final Color color;
  const Game({required this.title, required this.genre, required this.emoji, required this.color});
}

class MyGameListApp extends StatelessWidget {
  const MyGameListApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(brightness: Brightness.dark),
      home: GameListPage(),
    );
  }
}

class GameListPage extends StatelessWidget {
  const GameListPage({super.key});

  final List<Game> myGames = const [
    Game(title: "FC 25", genre: "Sport", emoji: "⚽", color: Colors.green),
    Game(title: "GTA VI", genre: "Action", emoji: "🚗", color: Colors.orange),
    Game(title: "Spider-Man", genre: "Aventure", emoji: "🕸️", color: Colors.red),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text("Mes Jeux iOS")),
      child: ListView.builder(
        itemCount: myGames.length,
        itemBuilder: (context, index) {
          return CupertinoListTile(
            title: Text(myGames[index].title),
            leading: Text(myGames[index].emoji),
          );
        },
      ),
    );
  }
}