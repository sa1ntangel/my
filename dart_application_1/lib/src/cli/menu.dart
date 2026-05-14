import 'dart:io';
import 'package:dart_application_1/src/data/cinema_database.dart';
import 'package:dart_application_1/src/domain/movie.dart';
import 'package:dart_application_1/src/domain/hall.dart';
import 'package:dart_application_1/src/domain/session.dart';
import 'package:dart_application_1/src/domain/ticket.dart';
import 'package:dart_application_1/src/domain/employee.dart';
import 'package:dart_application_1/src/cli/input_helper.dart';

void runMenu(CinemaDatabase db) {
  while (true) {
    print('');
    print('Кинотеатр');
    print('1 - Фильмы');
    print('2 - Залы');
    print('3 - Сеансы');
    print('4 - Билеты');
    print('5 - Сотрудники');
    print('6 - Показать всё из БД');
    print('0 - Выход');
    stdout.write('Выберите пункт: ');

    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _manageMovies(db);
        break;
      case '2':
        _manageHalls(db);
        break;
      case '3':
        _manageSessions(db);
        break;
      case '4':
        _manageTickets(db);
        break;
      case '5':
        _manageEmployees(db);
        break;
      case '6':
        _showAllFromDb(db);
        break;
      case '0':
        print('До свидания!');
        return;
      default:
        print('Неизвестная команда.');
    }
  }
}

void _manageMovies(CinemaDatabase db) {
  while (true) {
    print('');
    print('управление фильмами');
    print('1 - Список фильмов');
    print('2 - Добавить фильм');
    print('3 - Обновить фильм');
    print('4 - Удалить фильм');
    print('5 - Назад');
    stdout.write('Выберите пункт: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printMovies(db);
        break;
      case '2':
        _addMovie(db);
        break;
      case '3':
        _updateMovie(db);
        break;
      case '4':
        _deleteMovie(db);
        break;
      case '5':
        return;
      default:
        print('Неизвестная команда.');
    }
  }
}

void _printMovies(CinemaDatabase db) {
  final list = db.getAllMovies();
  if (list.isEmpty) {
    print('Фильмов нет.');
    return;
  }
  print('');
  print('--- ФИЛЬМЫ ---');
  for (final m in list) {
    print('id: ${m.id} | ${m.title} | ${m.director} | ${m.durationMinutes} мин | ${m.genre} | ${m.rating}');
  }
}

void _addMovie(CinemaDatabase db) {
  print('');
  print('добавление фильмиков');
  final id = DateTime.now().millisecondsSinceEpoch.toString();
  final title = InputHelper.readString('Название: ', required: true);
  final director = InputHelper.readString('Режиссер: ', required: true);
  final duration = InputHelper.readInt('Длительность (минуты): ', positive: true);
  final genre = InputHelper.readString('Жанр: ', required: true);
  final rating = InputHelper.readDouble('Рейтинг (0-10): ', positive: true);

  db.insertMovie(Movie(
    id: id,
    title: title,
    director: director,
    durationMinutes: duration,
    genre: genre,
    rating: rating.clamp(0.0, 10.0),
  ));
  print('Фильм сохранён.');
}

void _updateMovie(CinemaDatabase db) {
  _printMovies(db);
  final id = InputHelper.readString('id фильма для обновления: ', required: true);
  final movie = db.getMovieById(id);
  
  if (movie == null) {
    print('Фильм не найден.');
    return;
  }
  
  print('');
  print('обнова фильмов');
  final title = InputHelper.readString('Название (${movie.title}): ', required: false);
  final director = InputHelper.readString('Режиссер (${movie.director}): ', required: false);
  final durationStr = InputHelper.readString('Длительность (${movie.durationMinutes} мин): ', required: false);
  final genre = InputHelper.readString('Жанр (${movie.genre}): ', required: false);
  final ratingStr = InputHelper.readString('Рейтинг (${movie.rating}): ', required: false);
  
  db.updateMovie(Movie(
    id: movie.id,
    title: title.isNotEmpty ? title : movie.title,
    director: director.isNotEmpty ? director : movie.director,
    durationMinutes: durationStr.isNotEmpty ? int.parse(durationStr) : movie.durationMinutes,
    genre: genre.isNotEmpty ? genre : movie.genre,
    rating: ratingStr.isNotEmpty ? double.parse(ratingStr) : movie.rating,
  ));
  print('Фильм обновлён.');
}

void _deleteMovie(CinemaDatabase db) {
  _printMovies(db);
  final id = InputHelper.readString('id фильма для удаления: ', required: true);
  stdout.write('Вы уверены? (y/n): ');
  if (stdin.readLineSync()?.toLowerCase() == 'y') {
    db.deleteMovie(id);
    print('Фильм удалён.');
  }
}

void _manageHalls(CinemaDatabase db) {
  while (true) {
    print('');
    print('управление залами');
    print('1 - Список залов');
    print('2 - Добавить зал');
    print('3 - Обновить зал');
    print('4 - Удалить зал');
    print('5 - Назад');
    stdout.write('Выберите пункт: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printHalls(db);
        break;
      case '2':
        _addHall(db);
        break;
      case '3':
        _updateHall(db);
        break;
      case '4':
        _deleteHall(db);
        break;
      case '5':
        return;
      default:
        print('Неизвестная команда.');
    }
  }
}

void _printHalls(CinemaDatabase db) {
  final list = db.getAllHalls();
  if (list.isEmpty) {
    print('Залов нет.');
    return;
  }
  print('');
  print('--- ЗАЛЫ ---');
  for (final h in list) {
    print('id: ${h.id} | ${h.name} | вместимость: ${h.capacity} | тип: ${h.type}');
  }
}

void _addHall(CinemaDatabase db) {
  print('');
  print('добавление сеанса');
  final id = DateTime.now().millisecondsSinceEpoch.toString();
  final name = InputHelper.readString('Название зала: ', required: true);
  final capacity = InputHelper.readInt('Вместимость: ', positive: true);
  final type = InputHelper.readString('Тип (STANDARD/VIP/IMAX): ', required: true);

  db.insertHall(Hall(
    id: id,
    name: name,
    capacity: capacity,
    type: type.toUpperCase(),
  ));
  print('Зал сохранён.');
}

void _updateHall(CinemaDatabase db) {
  _printHalls(db);
  final id = InputHelper.readString('id зала для обновления: ', required: true);
  final hall = db.getHallById(id);
  
  if (hall == null) {
    print('Зал не найден.');
    return;
  }
  
  print('');
  print('--- ОБНОВЛЕНИЕ ЗАЛА ---');
  final name = InputHelper.readString('Название (${hall.name}): ', required: false);
  final capacityStr = InputHelper.readString('Вместимость (${hall.capacity}): ', required: false);
  final type = InputHelper.readString('Тип (${hall.type}): ', required: false);
  
  db.updateHall(Hall(
    id: hall.id,
    name: name.isNotEmpty ? name : hall.name,
    capacity: capacityStr.isNotEmpty ? int.parse(capacityStr) : hall.capacity,
    type: type.isNotEmpty ? type.toUpperCase() : hall.type,
  ));
  print('Зал обновлён.');
}

void _deleteHall(CinemaDatabase db) {
  _printHalls(db);
  final id = InputHelper.readString('id зала для удаления: ', required: true);
  stdout.write('Вы уверены? (y/n): ');
  if (stdin.readLineSync()?.toLowerCase() == 'y') {
    db.deleteHall(id);
    print('Зал удалён.');
  }
}

void _manageSessions(CinemaDatabase db) {
  while (true) {
    print('');
    print('управление сеансами');
    print('1 - Список сеансов');
    print('2 - Добавить сеанс');
    print('3 - Обновить сеанс');
    print('4 - Удалить сеанс');
    print('5 - Назад');
    stdout.write('Выберите пункт: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printSessions(db);
        break;
      case '2':
        _addSession(db);
        break;
      case '3':
        _updateSession(db);
        break;
      case '4':
        _deleteSession(db);
        break;
      case '5':
        return;
      default:
        print('Неизвестная команда.');
    }
  }
}

void _printSessions(CinemaDatabase db) {
  final list = db.getAllSessions();
  if (list.isEmpty) {
    print('Сеансов нет.');
    return;
  }
  print('');
  print('--- СЕАНСЫ ---');
  for (final s in list) {
    final movie = db.getMovieById(s.movieId);
    final hall = db.getHallById(s.hallId);
    print('id: ${s.id} | ${movie?.title ?? '?'} | зал: ${hall?.name ?? '?'} | ${s.startTime.toLocal()} | ${s.price} руб');
  }
}

void _addSession(CinemaDatabase db) {
  print('');
  print('добавление сеанса');
  print('Доступные фильмы:');
  _printMovies(db);
  print('Доступные залы:');
  _printHalls(db);
  
  final id = DateTime.now().millisecondsSinceEpoch.toString();
  final movieId = InputHelper.readString('id фильма: ', required: true);
  final hallId = InputHelper.readString('id зала: ', required: true);
  final startTime = InputHelper.readDateTime('Дата и время (например 2026-05-13 15:30): ');
  final price = InputHelper.readDouble('Цена билета: ', positive: true);

  db.insertSession(Session(
    id: id,
    movieId: movieId,
    hallId: hallId,
    startTime: startTime,
    price: price,
  ));
  print('Сеанс сохранён.');
}

void _updateSession(CinemaDatabase db) {
  _printSessions(db);
  final id = InputHelper.readString('id сеанса для обновления: ', required: true);
  final session = db.getSessionById(id);
  
  if (session == null) {
    print('Сеанс не найден.');
    return;
  }
  
  print('');
  print('обнова сеанса');
  final movieId = InputHelper.readString('id фильма (${session.movieId}): ', required: false);
  final hallId = InputHelper.readString('id зала (${session.hallId}): ', required: false);
  final priceStr = InputHelper.readString('Цена (${session.price}): ', required: false);
  
  db.updateSession(Session(
    id: session.id,
    movieId: movieId.isNotEmpty ? movieId : session.movieId,
    hallId: hallId.isNotEmpty ? hallId : session.hallId,
    startTime: session.startTime,
    price: priceStr.isNotEmpty ? double.parse(priceStr) : session.price,
  ));
  print('Сеанс обновлён.');
}

void _deleteSession(CinemaDatabase db) {
  _printSessions(db);
  final id = InputHelper.readString('id сеанса для удаления: ', required: true);
  stdout.write('Вы уверены? (y/n): ');
  if (stdin.readLineSync()?.toLowerCase() == 'y') {
    db.deleteSession(id);
    print('Сеанс удалён.');
  }
}

void _manageTickets(CinemaDatabase db) {
  while (true) {
    print('');
    print('управление билетиками');
    print('1 - Список билетов');
    print('2 - Продать билет');
    print('3 - Обновить статус билета');
    print('4 - Отменить билет');
    print('5 - Назад');
    stdout.write('Выберите пункт: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printTickets(db);
        break;
      case '2':
        _addTicket(db);
        break;
      case '3':
        _updateTicket(db);
        break;
      case '4':
        _deleteTicket(db);
        break;
      case '5':
        return;
      default:
        print('Неизвестная команда.');
    }
  }
}

void _printTickets(CinemaDatabase db) {
  final list = db.getAllTickets();
  if (list.isEmpty) {
    print('Билетов нет.');
    return;
  }
  print('');
  print('билеты');
  for (final t in list) {
    final session = db.getSessionById(t.sessionId);
    final employee = db.getEmployeeById(t.employeeId);
    print('id: ${t.id} | сеанс: ${session?.id} | место: ${t.seatNumber} | статус: ${t.status} | продал: ${employee?.name}');
  }
}

void _addTicket(CinemaDatabase db) {
  print('');
  print('продажа билетика');
  print('Доступные сеансы:');
  _printSessions(db);
  print('Доступные сотрудники:');
  _printEmployees(db);
  
  final id = DateTime.now().millisecondsSinceEpoch.toString();
  final sessionId = InputHelper.readString('id сеанса: ', required: true);
  final employeeId = InputHelper.readString('id сотрудника: ', required: true);
  final seatNumber = InputHelper.readInt('Номер места: ', positive: true);

  db.insertTicket(Ticket(
    id: id,
    sessionId: sessionId,
    employeeId: employeeId,
    seatNumber: seatNumber,
    purchaseTime: DateTime.now(),
    status: 'ПРОДАН',
  ));
  print('Билет продан.');
}

void _updateTicket(CinemaDatabase db) {
  _printTickets(db);
  final id = InputHelper.readString('id билета для обновления: ', required: true);
  final ticket = db.getTicketById(id);
  
  if (ticket == null) {
    print('Билет не найден.');
    return;
  }
  
  print('');
  print('обновление статуса билета');
  print('Текущий статус: ${ticket.status}');
  final newStatus = InputHelper.readString('Новый статус (ПРОДАН/ВОЗВРАЩЕН/ИСПОЛЬЗОВАН): ', required: true);
  
  db.updateTicket(Ticket(
    id: ticket.id,
    sessionId: ticket.sessionId,
    employeeId: ticket.employeeId,
    seatNumber: ticket.seatNumber,
    purchaseTime: ticket.purchaseTime,
    status: newStatus.toUpperCase(),
  ));
  print('Статус билета обновлён.');
}

void _deleteTicket(CinemaDatabase db) {
  _printTickets(db);
  final id = InputHelper.readString('id билета для отмены: ', required: true);
  stdout.write('Вы уверены? (y/n): ');
  if (stdin.readLineSync()?.toLowerCase() == 'y') {
    db.deleteTicket(id);
    print('Билет отменён.');
  }
}

void _manageEmployees(CinemaDatabase db) {
  while (true) {
    print('');
    print('управление сотрудниками');
    print('1 - Список сотрудников');
    print('2 - Добавить сотрудника');
    print('3 - Обновить сотрудника');
    print('4 - Удалить сотрудника');
    print('5 - Назад');
    stdout.write('Выберите пункт: ');
    
    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printEmployees(db);
        break;
      case '2':
        _addEmployee(db);
        break;
      case '3':
        _updateEmployee(db);
        break;
      case '4':
        _deleteEmployee(db);
        break;
      case '5':
        return;
      default:
        print('Неизвестная команда.');
    }
  }
}

void _printEmployees(CinemaDatabase db) {
  final list = db.getAllEmployees();
  if (list.isEmpty) {
    print('Сотрудников нет.');
    return;
  }
  print('');
  print('--- СОТРУДНИКИ ---');
  for (final e in list) {
    print('id: ${e.id} | ${e.name} | ${e.position} | ${e.phone} | ${e.salary} руб');
  }
}

void _addEmployee(CinemaDatabase db) {
  print('');
  print('добавление сотрудников');
  final id = DateTime.now().millisecondsSinceEpoch.toString();
  final name = InputHelper.readString('Имя: ', required: true);
  final position = InputHelper.readString('Должность: ', required: true);
  final phone = InputHelper.readString('Телефон: ', required: true);
  final salary = InputHelper.readDouble('Зарплата: ', positive: true);

  db.insertEmployee(Employee(
    id: id,
    name: name,
    position: position,
    phone: phone,
    salary: salary,
  ));
  print('Сотрудник сохранён.');
}

void _updateEmployee(CinemaDatabase db) {
  _printEmployees(db);
  final id = InputHelper.readString('id сотрудника для обновления: ', required: true);
  final employee = db.getEmployeeById(id);
  
  if (employee == null) {
    print('Сотрудник не найден.');
    return;
  }
  
  print('');
  print('обновление сотрудника ');
  final name = InputHelper.readString('Имя (${employee.name}): ', required: false);
  final position = InputHelper.readString('Должность (${employee.position}): ', required: false);
  final phone = InputHelper.readString('Телефон (${employee.phone}): ', required: false);
  final salaryStr = InputHelper.readString('Зарплата (${employee.salary}): ', required: false);
  
  db.updateEmployee(Employee(
    id: employee.id,
    name: name.isNotEmpty ? name : employee.name,
    position: position.isNotEmpty ? position : employee.position,
    phone: phone.isNotEmpty ? phone : employee.phone,
    salary: salaryStr.isNotEmpty ? double.parse(salaryStr) : employee.salary,
  ));
  print('Сотрудник обновлён.');
}

void _deleteEmployee(CinemaDatabase db) {
  _printEmployees(db);
  final id = InputHelper.readString('id сотрудника для удаления: ', required: true);
  stdout.write('Вы уверены? (y/n): ');
  if (stdin.readLineSync()?.toLowerCase() == 'y') {
    db.deleteEmployee(id);
    print('Сотрудник удалён.');
  }
}

void _showAllFromDb(CinemaDatabase db) {
  print('');
  print(' все данные из бд ');
  print('');
  _printMovies(db);
  print('');
  _printHalls(db);
  print('');
  _printSessions(db);
  print('');
  _printTickets(db);
  print('');
  _printEmployees(db);
  print('');
 
}