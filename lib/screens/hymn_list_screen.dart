import 'package:flutter/material.dart';
import '../data/hymn_repository.dart';
import '../data/hymn_model.dart';
import 'hymn_viewer_screen.dart';
import '../data/favorites_service.dart';
import '../data/language_service.dart';

class HymnListScreen extends StatefulWidget {
  const HymnListScreen({super.key});

  @override
  State<HymnListScreen> createState() => _HymnListScreenState();
}

class _HymnListScreenState extends State<HymnListScreen> {
  late Future<List<Hymn>> hymnsFuture;

  String _currentQuery = "";

  String currentLanguage = 'en';

  List<Hymn> allHymns = [];
  List<Hymn> filteredHymns = [];

  @override
  void initState() {
    super.initState();
    _loadLanguagePreference();
  }

  void _loadLanguagePreference() async {
    String savedLang = await LanguageService().getSavedLanguage();
    setState(() {
      currentLanguage = savedLang;
      hymnsFuture = HymnRepository().loadHymns(savedLang);
    });
  }

  void filterHymns(String query) {
    _currentQuery = query.toLowerCase();

    setState(() {
      if (_currentQuery.isEmpty) {
        filteredHymns = allHymns;
      } else {
        filteredHymns = allHymns.where((hymn) {
          return hymn.title.toLowerCase().contains(_currentQuery) ||
              hymn.lyrics.toLowerCase().contains(_currentQuery);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SolaCantio Hymns"),
        actions: [
          DropdownButton<String>(
            value: currentLanguage,
            underline: const SizedBox(),
            dropdownColor: Colors.white,
            items: const [
              DropdownMenuItem(value: 'en', child: Text("EN")),
              DropdownMenuItem(value: 'tl', child: Text("TL")),
              DropdownMenuItem(value: 'ce', child: Text("CEB")),
            ],
            onChanged: (value) async {
              if (value != null) {
                setState(() {
                  currentLanguage = value;
                  hymnsFuture = HymnRepository().loadHymns(currentLanguage);
                  filteredHymns = [];
                  _currentQuery = "";
                });

                await LanguageService().saveLanguage(value);
              }
            },
          ),
        ],
      ),

      body: FutureBuilder<List<Hymn>>(
        future: hymnsFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          allHymns = snapshot.data!;

          // If user has not typed anything → show all hymns
          if (_currentQuery.isEmpty) {
            filteredHymns = allHymns;
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  onChanged: filterHymns,
                  decoration: InputDecoration(
                    hintText: "Search hymns...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: filteredHymns.length,
                  itemBuilder: (context, index) {
                    final hymn = filteredHymns[index];

                    return FutureBuilder<bool>(
                      future: FavoritesService().isFavorite(hymn.id),
                      builder: (context, snapshot) {
                        final isFav = snapshot.data ?? false;

                        return ListTile(
                          title: Text(hymn.title),
                          subtitle: Text(hymn.language.toUpperCase()),
                          trailing: IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.red : Colors.grey,
                            ),
                            onPressed: () async {
                              await FavoritesService().toggleFavorite(hymn.id);
                              setState(
                                () {},
                              ); // refresh list to update heart icon
                            },
                          ),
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
              ),
            ],
          );
        },
      ),
    );
  }
}
