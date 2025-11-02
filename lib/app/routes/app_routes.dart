// ignore_for_file: constant_identifier_names, unused_field

part of 'app_pages.dart';

// KELAS INI HANYA BERISI NAMA-NAMA RUTE
abstract class Routes {
  Routes._(); // private constructor

  static const LOGIN = _Paths.LOGIN;
  static const SIGNUP = _Paths.SIGNUP;
  static const THEATER = _Paths.THEATER;
  static const LOGIN = _Paths.LOGIN;
  static const LOGIN = _Paths.LOGIN;
  static const SIGNUP = _Paths.SIGNUP;
  static const THEATER = _Paths.THEATER;
}

// KELAS INI BERISI PATH DARI SETIAP RUTE
abstract class _Paths {
  _Paths._();

  static const LOGIN = '/login';
  static const SIGNUP = '/signup';
  static const THEATER = '/theater';
  static const LOGIN = '/login';
  static const LOGIN = '/login';
  static const SIGNUP = '/signup';
  static const THEATER = '/theater';
}
