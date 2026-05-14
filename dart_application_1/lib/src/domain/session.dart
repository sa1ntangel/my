import 'identity.dart';

class Session implements Identity {
  @override
  final String id;
  final String movieId;
  final String hallId;
  final DateTime startTime;
  final double price;

  const Session({
    required this.id,
    required this.movieId,
    required this.hallId,
    required this.startTime,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'movieId': movieId,
        'hallId': hallId,
        'startTime': startTime.toIso8601String(),
        'price': price,
      };

  factory Session.fromMap(Map<String, dynamic> map) {
    return Session(
      id: map['id'] as String,
      movieId: map['movieId'] as String,
      hallId: map['hallId'] as String,
      startTime: DateTime.parse(map['startTime'] as String),
      price: _asDouble(map['price']),
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw FormatException('Ожидали число', value);
  }
}