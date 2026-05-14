import 'identity.dart';

class Employee implements Identity {
  @override
  final String id;
  final String name;
  final String position;
  final String phone;
  final double salary;

  const Employee({
    required this.id,
    required this.name,
    required this.position,
    required this.phone,
    required this.salary,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'position': position,
        'phone': phone,
        'salary': salary,
      };

  factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      id: map['id'] as String,
      name: map['name'] as String,
      position: map['position'] as String,
      phone: map['phone'] as String,
      salary: _asDouble(map['salary']),
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw FormatException('Ожидали число', value);
  }
}