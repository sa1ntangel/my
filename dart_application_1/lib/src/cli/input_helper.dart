import 'dart:io';

class InputHelper {
  static String readString(String label, {bool required = true}) {
    while (true) {
      stdout.write(label);
      final input = stdin.readLineSync()?.trim() ?? '';
      
      if (required && input.isEmpty) {
        print('Ошибка: Поле обязательно для заполнения!');
        continue;
      }
      return input;
    }
  }

  static int readInt(String label, {bool positive = false}) {
    while (true) {
      stdout.write(label);
      final input = stdin.readLineSync()?.trim() ?? '';
      
      if (input.isEmpty) {
        print('Ошибка: Поле обязательно для заполнения!');
        continue;
      }
      
      try {
        final value = int.parse(input);
        if (positive && value <= 0) {
          print('Ошибка: Значение должно быть больше 0!');
          continue;
        }
        return value;
      } catch (e) {
        print('Ошибка: Введите целое число!');
      }
    }
  }

  static double readDouble(String label, {bool positive = false}) {
    while (true) {
      stdout.write(label);
      final input = stdin.readLineSync()?.trim().replaceAll(',', '.') ?? '';
      
      if (input.isEmpty) {
        print('Ошибка: Поле обязательно для заполнения!');
        continue;
      }
      
      try {
        final value = double.parse(input);
        if (positive && value <= 0) {
          print('Ошибка: Значение должно быть больше 0!');
          continue;
        }
        return value;
      } catch (e) {
        print('Ошибка: Введите число!');
      }
    }
  }

  static DateTime readDateTime(String label) {
    while (true) {
      stdout.write(label);
      final input = stdin.readLineSync()?.trim() ?? '';
      
      if (input.isEmpty) {
        print('Ошибка: Поле обязательно для заполнения!');
        continue;
      }
      
      try {
        String dateString = input;
        if (!input.contains('T') && input.contains(' ')) {
          dateString = input.replaceFirst(' ', 'T');
        }
        if (!dateString.contains(':')) {
          dateString = '$dateString:00';
        }
        return DateTime.parse(dateString);
      } catch (e) {
        print('Ошибка: Введите корректную дату и время (например: 2026-05-13 15:30)');
      }
    }
  }
}