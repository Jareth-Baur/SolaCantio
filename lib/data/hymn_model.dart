class Hymn {
  final int id;
  final String title;
  final String lyrics;
  final String language;

  Hymn({
    required this.id,
    required this.title,
    required this.lyrics,
    required this.language,
  });

  factory Hymn.fromJson(Map<String, dynamic> json) {
    return Hymn(
      id: json['id'],
      title: json['title'],
      lyrics: json['lyrics'],
      language: json['language'],
    );
  }
}
