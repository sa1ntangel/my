import 'identity.dart';

class Ticket implements Identity {
  @override
  final String id;
  final String sessionId;
  final String employeeId;
  final int seatNumber;
  final DateTime purchaseTime;
  final String status;

  const Ticket({
    required this.id,
    required this.sessionId,
    required this.employeeId,
    required this.seatNumber,
    required this.purchaseTime,
    required this.status,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'sessionId': sessionId,
        'employeeId': employeeId,
        'seatNumber': seatNumber,
        'purchaseTime': purchaseTime.toIso8601String(),
        'status': status,
      };

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id'] as String,
      sessionId: map['sessionId'] as String,
      employeeId: map['employeeId'] as String,
      seatNumber: _asInt(map['seatNumber']),
      purchaseTime: DateTime.parse(map['purchaseTime'] as String),
      status: map['status'] as String,
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число', value);
  }
}