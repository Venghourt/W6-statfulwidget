import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Favorite cards"),
        ),
        body: Column(
          children: [
            FavoriteList(initialFavorite: true),
            FavoriteList(initialFavorite: false),
            FavoriteList(initialFavorite: true)
          ]
        ),
      ),
    );
  }
}

class FavoriteList extends StatefulWidget {
  final bool initialFavorite;

  const FavoriteList({super.key, required this.initialFavorite});

  @override
  State<FavoriteList> createState() => _FavoriteListState();
}

class _FavoriteListState extends State<FavoriteList> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.initialFavorite;
  }

  Color get favoriteColor => isFavorite ? Colors.red : Colors.grey;
  IconData get favoriteIcon =>
      isFavorite ? Icons.favorite : Icons.favorite_border;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'title',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text('description'),
              ],
            ),
          ),
          IconButton(
            onPressed: () => {
              setState(() {
                isFavorite = !isFavorite;
              }),
            },
            icon: Icon(favoriteIcon, color: favoriteColor),
          ),
        ],
      ),
    );
  }
}
