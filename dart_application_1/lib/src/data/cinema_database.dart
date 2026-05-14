import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' hide Session;

import 'package:dart_application_1/src/domain/movie.dart';
import 'package:dart_application_1/src/domain/hall.dart';
import 'package:dart_application_1/src/domain/session.dart';
import 'package:dart_application_1/src/domain/ticket.dart';
import 'package:dart_application_1/src/domain/employee.dart';

class CinemaDatabase {
  final Database _sqlite;

  CinemaDatabase(String filePath) : _sqlite = sqlite3.open(filePath) {
    _createTables();
  }

  factory CinemaDatabase.inApp() {
    final filePath = p.join(Directory.current.path, 'cinema.db');
    return CinemaDatabase(filePath);
  }

  factory CinemaDatabase.inMemory() {
    return CinemaDatabase(':memory:');
  }

  void _createTables() {
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS movies (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        director TEXT NOT NULL,
        durationMinutes INTEGER NOT NULL,
        genre TEXT NOT NULL,
        rating REAL NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS halls (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        capacity INTEGER NOT NULL,
        type TEXT NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS sessions (
        id TEXT PRIMARY KEY,
        movieId TEXT NOT NULL,
        hallId TEXT NOT NULL,
        startTime TEXT NOT NULL,
        price REAL NOT NULL,
        FOREIGN KEY (movieId) REFERENCES movies(id) ON DELETE CASCADE,
        FOREIGN KEY (hallId) REFERENCES halls(id) ON DELETE CASCADE
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS employees (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        position TEXT NOT NULL,
        phone TEXT NOT NULL,
        salary REAL NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS tickets (
        id TEXT PRIMARY KEY,
        sessionId TEXT NOT NULL,
        employeeId TEXT NOT NULL,
        seatNumber INTEGER NOT NULL,
        purchaseTime TEXT NOT NULL,
        status TEXT NOT NULL,
        FOREIGN KEY (sessionId) REFERENCES sessions(id) ON DELETE CASCADE,
        FOREIGN KEY (employeeId) REFERENCES employees(id) ON DELETE CASCADE
      );
    ''');
  }

  void insertMovie(Movie movie) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO movies(id,title,director,durationMinutes,genre,rating) VALUES(?,?,?,?,?,?)',
      [movie.id, movie.title, movie.director, movie.durationMinutes, movie.genre, movie.rating],
    );
  }

  List<Movie> getAllMovies() {
    final rows = _sqlite.select('SELECT id,title,director,durationMinutes,genre,rating FROM movies');
    return rows.map((row) => Movie.fromMap(row)).toList();
  }

  Movie? getMovieById(String id) {
    final rows = _sqlite.select(
      'SELECT id,title,director,durationMinutes,genre,rating FROM movies WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Movie.fromMap(rows.first) : null;
  }

  void updateMovie(Movie movie) {
    _sqlite.execute(
      'UPDATE movies SET title=?, director=?, durationMinutes=?, genre=?, rating=? WHERE id=?',
      [movie.title, movie.director, movie.durationMinutes, movie.genre, movie.rating, movie.id],
    );
  }

  void deleteMovie(String id) {
    _sqlite.execute('DELETE FROM movies WHERE id=?', [id]);
  }

  void insertHall(Hall hall) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO halls(id,name,capacity,type) VALUES(?,?,?,?)',
      [hall.id, hall.name, hall.capacity, hall.type],
    );
  }

  List<Hall> getAllHalls() {
    final rows = _sqlite.select('SELECT id,name,capacity,type FROM halls');
    return rows.map((row) => Hall.fromMap(row)).toList();
  }

  Hall? getHallById(String id) {
    final rows = _sqlite.select(
      'SELECT id,name,capacity,type FROM halls WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Hall.fromMap(rows.first) : null;
  }

  void updateHall(Hall hall) {
    _sqlite.execute(
      'UPDATE halls SET name=?, capacity=?, type=? WHERE id=?',
      [hall.name, hall.capacity, hall.type, hall.id],
    );
  }

  void deleteHall(String id) {
    _sqlite.execute('DELETE FROM halls WHERE id=?', [id]);
  }

  void insertSession(Session session) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO sessions(id,movieId,hallId,startTime,price) VALUES(?,?,?,?,?)',
      [session.id, session.movieId, session.hallId, session.startTime.toIso8601String(), session.price],
    );
  }

  List<Session> getAllSessions() {
    final rows = _sqlite.select('SELECT id,movieId,hallId,startTime,price FROM sessions');
    return rows.map((row) => Session.fromMap(row)).toList();
  }

  Session? getSessionById(String id) {
    final rows = _sqlite.select(
      'SELECT id,movieId,hallId,startTime,price FROM sessions WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Session.fromMap(rows.first) : null;
  }

  void updateSession(Session session) {
    _sqlite.execute(
      'UPDATE sessions SET movieId=?, hallId=?, startTime=?, price=? WHERE id=?',
      [session.movieId, session.hallId, session.startTime.toIso8601String(), session.price, session.id],
    );
  }

  void deleteSession(String id) {
    _sqlite.execute('DELETE FROM sessions WHERE id=?', [id]);
  }

  void insertTicket(Ticket ticket) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO tickets(id,sessionId,employeeId,seatNumber,purchaseTime,status) VALUES(?,?,?,?,?,?)',
      [ticket.id, ticket.sessionId, ticket.employeeId, ticket.seatNumber, ticket.purchaseTime.toIso8601String(), ticket.status],
    );
  }

  List<Ticket> getAllTickets() {
    final rows = _sqlite.select('SELECT id,sessionId,employeeId,seatNumber,purchaseTime,status FROM tickets');
    return rows.map((row) => Ticket.fromMap(row)).toList();
  }

  Ticket? getTicketById(String id) {
    final rows = _sqlite.select(
      'SELECT id,sessionId,employeeId,seatNumber,purchaseTime,status FROM tickets WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Ticket.fromMap(rows.first) : null;
  }

  void updateTicket(Ticket ticket) {
    _sqlite.execute(
      'UPDATE tickets SET sessionId=?, employeeId=?, seatNumber=?, purchaseTime=?, status=? WHERE id=?',
      [ticket.sessionId, ticket.employeeId, ticket.seatNumber, ticket.purchaseTime.toIso8601String(), ticket.status, ticket.id],
    );
  }

  void deleteTicket(String id) {
    _sqlite.execute('DELETE FROM tickets WHERE id=?', [id]);
  }

  void insertEmployee(Employee employee) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO employees(id,name,position,phone,salary) VALUES(?,?,?,?,?)',
      [employee.id, employee.name, employee.position, employee.phone, employee.salary],
    );
  }

  List<Employee> getAllEmployees() {
    final rows = _sqlite.select('SELECT id,name,position,phone,salary FROM employees');
    return rows.map((row) => Employee.fromMap(row)).toList();
  }

  Employee? getEmployeeById(String id) {
    final rows = _sqlite.select(
      'SELECT id,name,position,phone,salary FROM employees WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Employee.fromMap(rows.first) : null;
  }

  void updateEmployee(Employee employee) {
    _sqlite.execute(
      'UPDATE employees SET name=?, position=?, phone=?, salary=? WHERE id=?',
      [employee.name, employee.position, employee.phone, employee.salary, employee.id],
    );
  }

  void deleteEmployee(String id) {
    _sqlite.execute('DELETE FROM employees WHERE id=?', [id]);
  }

  void close() {
    _sqlite.dispose();
  }
}