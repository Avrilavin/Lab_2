class Movie {
  final String id;
  final String title;
  final double rating;
  final String genre;

  Movie({
    String? id,
    required this.title,
    required this.rating,
    required this.genre,
  }) : id = id ?? DateTime.now().toString();
}
