import 'package:flutter/material.dart';
import '../data/hymn_model.dart';

class HymnViewerScreen extends StatelessWidget {
  final Hymn hymn;

  const HymnViewerScreen({super.key, required this.hymn});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(hymn.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            hymn.lyrics,
            style: const TextStyle(
              fontSize: 20,
              height: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
