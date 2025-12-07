import 'package:flutter/material.dart';
import '../data/hymn_repository.dart';
import '../data/hymn_model.dart';
import '../data/favorites_service.dart';
import 'hymn_viewer_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Hymn>> favoritesFuture;

  Future<List<Hymn>> loadFavorites() async {
    final allHymns = await HymnRepository().loadHymns('en');
    final favIds = await FavoritesService().getFavorites();

    return allHymns.where((h) => favIds.contains(h.id)).toList();
  }

  @override
  void initState() {
    super.initState();
    favoritesFuture = loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: FutureBuilder<List<Hymn>>(
        future: favoritesFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final favs = snapshot.data!;
          if (favs.isEmpty) {
            return const Center(child: Text("No favorites yet."));
          }

          return ListView.builder(
            itemCount: favs.length,
            itemBuilder: (context, index) {
              final hymn = favs[index];
              return ListTile(
                title: Text(hymn.title),
                subtitle: Text(hymn.language.toUpperCase()),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HymnViewerScreen(hymn: hymn),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
