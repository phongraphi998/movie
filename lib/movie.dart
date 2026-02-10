class Movie {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String releaseDate;
  final double voteAverage;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.releaseDate,
    required this.voteAverage,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: (json['id'] ?? 0) as int,
      title: (json['title'] ?? '') as String,
      overview: (json['overview'] ?? '') as String,
      posterPath: (json['poster_path'] ?? '') as String,
      releaseDate: (json['release_date'] ?? '') as String,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
    );
  }

  String get posterUrl => posterPath.isEmpty
      ? ''
      : 'https://image.tmdb.org/t/p/w500$posterPath';

  String get releaseYear {
    if (releaseDate.isEmpty) return '';
    final dt = DateTime.tryParse(releaseDate);
    if (dt != null) return dt.year.toString();
    if (releaseDate.length >= 4) return releaseDate.substring(0, 4);
    return '';
  }
}
