class Movie {
  final String id;
  final String title;
  final String posterUrl;
  final String year;
  final String genre;
  final String? description;

  const Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.year,
    required this.genre,
    this.description,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Sem título',
      posterUrl: json['poster_url'] as String? ?? '',
      year: json['year'] as String? ?? '',
      genre: json['genre'] as String? ?? '',
      description: json['description'] as String?,
    );
  }
}
