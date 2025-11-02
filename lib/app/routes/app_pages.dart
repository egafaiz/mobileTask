// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';
import 'package:xxiapp/app/modules/login/bindings/login_binding.dart';
import 'package:xxiapp/app/modules/login/views/login_view.dart';
import 'package:xxiapp/app/modules/signup/bindings/signup_binding.dart';
import 'package:xxiapp/app/modules/signup/views/signup_view.dart';
import 'package:xxiapp/app/modules/theater/bindings/theater_binding.dart';
import 'package:xxiapp/app/modules/theater/views/theater_view.dart';

import '../modules/Login/bindings/login_binding.dart';
import '../modules/Login/bindings/login_binding.dart';
import '../modules/Login/views/login_view.dart';
import '../modules/Login/views/login_view.dart';
import '../modules/Signup/bindings/signup_binding.dart';
import '../modules/Signup/views/signup_view.dart';
import '../modules/Theater/bindings/theater_binding.dart';
import '../modules/Theater/views/theater_view.dart';

part 'app_routes.dart';

// KELAS INI MENGATUR HALAMAN, RUTE, DAN BINDINGNYA
class AppPages {
  AppPages._();

  // Rute awal saat aplikasi dibuka
  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(), // Binding controller ke view
      children: [
        GetPage(
          name: _Paths.LOGIN,
          page: () => const LoginView(),
          binding: LoginBinding(),
        ),
        GetPage(
          name: _Paths.LOGIN,
          page: () => const LoginView(),
          binding: LoginBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
      children: [
        GetPage(
          name: _Paths.SIGNUP,
          page: () => const SignupView(),
          binding: SignupBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.THEATER,
      page: () => const TheaterView(),
      binding: TheaterBinding(),
      children: [
        GetPage(
          name: _Paths.THEATER,
          page: () => const TheaterView(),
          binding: TheaterBinding(),
        ),
      ],
    ),
  ];
}
