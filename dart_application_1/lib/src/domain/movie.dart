import 'identity.dart';

class Movie implements Identity {
  @override
  final String id;
  final String title;
  final String director;
  final int durationMinutes;
  final String genre;
  final double rating;

  const Movie({
    required this.id,
    required this.title,
    required this.director,
    required this.durationMinutes,
    required this.genre,
    required this.rating,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'director': director,
        'durationMinutes': durationMinutes,
        'genre': genre,
        'rating': rating,
      };

  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'] as String,
      title: map['title'] as String,
      director: map['director'] as String,
      durationMinutes: _asInt(map['durationMinutes']),
      genre: map['genre'] as String,
      rating: _asDouble(map['rating']),
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw FormatException('Ожидали число', value);
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число', value);
  }
}