import 'identity.dart';

class Hall implements Identity {
  @override
  final String id;
  final String name;
  final int capacity;
  final String type;

  const Hall({
    required this.id,
    required this.name,
    required this.capacity,
    required this.type,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'capacity': capacity,
        'type': type,
      };

  factory Hall.fromMap(Map<String, dynamic> map) {
    return Hall(
      id: map['id'] as String,
      name: map['name'] as String,
      capacity: _asInt(map['capacity']),
      type: map['type'] as String,
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число', value);
  }
}