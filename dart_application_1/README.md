# dart_application_1 — модульное CLI-приложение на Dart

Консольное приложение для управления кинотеатром с хранением данных в SQLite.

## Предметная область

Система автоматизации кинотеатра:

- фильмы (`Movie`);
- залы (`Hall`);
- сеансы (`Session`) с привязкой к фильму и залу;
- билеты (`Ticket`) с привязкой к сеансу и сотруднику;
- сотрудники (`Employee`).

## Архитектура и структура папок

Проект разделен на модули по слоям:

```text
lib/
  dart_application_1.dart               # публичный экспорт
  src/
    domain/                # сущности и базовые интерфейсы
      identity.dart
      movie.dart
      hall.dart
      session.dart
      ticket.dart
      employee.dart
    data/                  # SQLite и SQL-логика
      cinema_database.dart
    cli/                   # меню и обработка ввода
      menu.dart
      input_helper.dart
bin/
  dart_application_1.dart               # точка входа (main)
test/
  dart_application_1_test.dart          # тесты