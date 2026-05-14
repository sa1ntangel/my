import 'package:dart_application_1/src/cli/menu.dart';
import 'package:dart_application_1/src/data/cinema_database.dart';

void main(List<String> arguments) {
  final db = CinemaDatabase.inApp();
  try {
    runMenu(db);
  } finally {
    db.close();
  }
}