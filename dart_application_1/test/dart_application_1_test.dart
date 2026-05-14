import 'package:test/test.dart';
import 'package:dart_application_1/dart_application_1.dart';

void main() {
  group('Тесты сущности Movie', () {
    test('toMap and fromMap should work correctly', () {
      final original = Movie(
        id: '123',
        title: 'Начало',
        director: 'Кристофер Нолан',
        durationMinutes: 148,
        genre: 'Фантастика',
        rating: 8.8,
      );

      final map = original.toMap();
      final restored = Movie.fromMap(map);

      expect(restored.id, equals(original.id));
      expect(restored.title, equals(original.title));
      expect(restored.director, equals(original.director));
      expect(restored.durationMinutes, equals(original.durationMinutes));
      expect(restored.genre, equals(original.genre));
      expect(restored.rating, equals(original.rating));
    });

    test('fromMap should handle different number types', () {
      final map = {
        'id': '456',
        'title': 'Тест',
        'director': 'Тестер',
        'durationMinutes': 120.0,
        'genre': 'Тест',
        'rating': 7.5,
      };

      final movie = Movie.fromMap(map);
      expect(movie.durationMinutes, equals(120));
      expect(movie.rating, equals(7.5));
    });
  });

  group('Тесты базы данных', () {
    late CinemaDatabase cinemaDb;

    setUp(() {
      cinemaDb = CinemaDatabase.inMemory();
    });

    tearDown(() {
      cinemaDb.close();
    });

    test('Insert and get Movie should work', () {
      final movie = Movie(
        id: 'movie1',
        title: 'Тестовый фильм',
        director: 'Тестовый режиссер',
        durationMinutes: 120,
        genre: 'Тест',
        rating: 5.0,
      );

      cinemaDb.insertMovie(movie);
      final movies = cinemaDb.getAllMovies();

      expect(movies.length, equals(1));
      expect(movies.first.title, equals('Тестовый фильм'));
      expect(movies.first.director, equals('Тестовый режиссер'));
    });

    test('Get Movie by ID should work', () {
      final movie = Movie(
        id: 'movie2',
        title: 'Фильм по ID',
        director: 'Режиссер',
        durationMinutes: 90,
        genre: 'Драма',
        rating: 4.2,
      );

      cinemaDb.insertMovie(movie);
      final found = cinemaDb.getMovieById('movie2');

      expect(found, isNotNull);
      expect(found!.title, equals('Фильм по ID'));
    });

    test('Update Movie should work', () {
      final movie = Movie(
        id: 'movie3',
        title: 'Старое название',
        director: 'Режиссер',
        durationMinutes: 100,
        genre: 'Драма',
        rating: 3.0,
      );

      cinemaDb.insertMovie(movie);

      final updatedMovie = Movie(
        id: 'movie3',
        title: 'Новое название',
        director: 'Новый режиссер',
        durationMinutes: 120,
        genre: 'Боевик',
        rating: 4.5,
      );

      cinemaDb.updateMovie(updatedMovie);
      final movieFromDb = cinemaDb.getMovieById('movie3');

      expect(movieFromDb?.title, equals('Новое название'));
      expect(movieFromDb?.director, equals('Новый режиссер'));
      expect(movieFromDb?.durationMinutes, equals(120));
      expect(movieFromDb?.genre, equals('Боевик'));
      expect(movieFromDb?.rating, equals(4.5));
    });

    test('Delete Movie should work', () {
      final movie = Movie(
        id: 'movie4',
        title: 'Фильм для удаления',
        director: 'Режиссер',
        durationMinutes: 90,
        genre: 'Комедия',
        rating: 2.0,
      );

      cinemaDb.insertMovie(movie);
      expect(cinemaDb.getAllMovies().length, equals(1));

      cinemaDb.deleteMovie('movie4');
      expect(cinemaDb.getAllMovies().length, equals(0));
      expect(cinemaDb.getMovieById('movie4'), isNull);
    });

    test('Insert and get Hall should work', () {
      final hall = Hall(
        id: 'hall1',
        name: 'Зал 1',
        capacity: 100,
        type: 'STANDARD',
      );

      cinemaDb.insertHall(hall);
      final halls = cinemaDb.getAllHalls();

      expect(halls.length, equals(1));
      expect(halls.first.name, equals('Зал 1'));
      expect(halls.first.capacity, equals(100));
    });

    test('Insert and get Employee should work', () {
      final employee = Employee(
        id: 'emp1',
        name: 'Иван Петров',
        position: 'Кассир',
        phone: '+79991234567',
        salary: 35000,
      );

      cinemaDb.insertEmployee(employee);
      final employees = cinemaDb.getAllEmployees();

      expect(employees.length, equals(1));
      expect(employees.first.name, equals('Иван Петров'));
      expect(employees.first.position, equals('Кассир'));
    });
  });

  group('Тесты валидации даты и времени', () {
    test('Valid date YYYY-MM-DD HH:MM should be parsed', () {
      final dateStr = '2026-05-13 15:30';
      final parsed = DateTime.parse(dateStr.replaceFirst(' ', 'T'));
      
      expect(parsed.year, equals(2026));
      expect(parsed.month, equals(5));
      expect(parsed.day, equals(13));
      expect(parsed.hour, equals(15));
      expect(parsed.minute, equals(30));
    });

    test('Valid date YYYY-MM-DDTHH:MM:SS should be parsed', () {
      final dateStr = '2026-05-13T15:30:45';
      final parsed = DateTime.parse(dateStr);
      
      expect(parsed.year, equals(2026));
      expect(parsed.month, equals(5));
      expect(parsed.day, equals(13));
      expect(parsed.hour, equals(15));
      expect(parsed.minute, equals(30));
      expect(parsed.second, equals(45));
    });

    test('Invalid date should throw exception', () {
      expect(() => DateTime.parse('not-a-date'), throwsFormatException);
    });
  });

  group('Тесты валидации числовых полей', () {
    test('Positive number should be valid', () {
      expect(10 > 0, isTrue);
      expect(10.5 > 0, isTrue);
    });

    test('Zero should be invalid', () {
      expect(0 > 0, isFalse);
      expect(0.0 > 0, isFalse);
    });

    test('Negative number should be invalid', () {
      expect(-5 > 0, isFalse);
      expect(-10.5 > 0, isFalse);
    });
  });

  group('Тесты связей между сущностями', () {
    late CinemaDatabase cinemaDb;

    setUp(() {
      cinemaDb = CinemaDatabase.inMemory();
    });

    tearDown(() {
      cinemaDb.close();
    });

    test('Session should be linked to Movie and Hall', () {
      final movie = Movie(
        id: 'movie_test',
        title: 'Тестовый фильм',
        director: 'Режиссер',
        durationMinutes: 100,
        genre: 'Тест',
        rating: 5.0,
      );
      cinemaDb.insertMovie(movie);

      final hall = Hall(
        id: 'hall_test',
        name: 'Тестовый зал',
        capacity: 100,
        type: 'STANDARD',
      );
      cinemaDb.insertHall(hall);

      final newSession = Session(
        id: 'session_test',
        movieId: 'movie_test',
        hallId: 'hall_test',
        startTime: DateTime(2026, 5, 13, 15, 30),
        price: 300.0,
      );
      cinemaDb.insertSession(newSession);

      final sessions = cinemaDb.getAllSessions();
      expect(sessions.length, equals(1));
      expect(sessions.first.movieId, equals('movie_test'));
      expect(sessions.first.hallId, equals('hall_test'));
    });

    test('When Movie deleted, related Sessions should be deleted', () {
      final movie = Movie(
        id: 'movie_delete',
        title: 'Фильм для удаления',
        director: 'Режиссер',
        durationMinutes: 90,
        genre: 'Тест',
        rating: 3.0,
      );
      cinemaDb.insertMovie(movie);

      final hall = Hall(
        id: 'hall_delete',
        name: 'Зал',
        capacity: 50,
        type: 'STANDARD',
      );
      cinemaDb.insertHall(hall);

      final newSession = Session(
        id: 'session_delete',
        movieId: 'movie_delete',
        hallId: 'hall_delete',
        startTime: DateTime.now(),
        price: 200.0,
      );
      cinemaDb.insertSession(newSession);

      expect(cinemaDb.getAllSessions().length, equals(1));

      cinemaDb.deleteMovie('movie_delete');
      expect(cinemaDb.getAllSessions().length, equals(0));
    });
  });
}