import 'package:finance/core/routes/app_routes.dart';
import 'package:finance/features/auth/Register/register_screen.dart';
import 'package:finance/features/auth/change_password/changed_password.dart';
import 'package:finance/features/auth/change_password/create_new_password.dart';
import 'package:finance/features/auth/forget_password/forget_password.dart';
import 'package:finance/features/auth/login_screen/login_screen.dart';
import 'package:finance/features/homeScreen/home_screen.dart';
import 'package:finance/features/mainScreen/main_screen.dart';
import 'package:finance/features/on_bording/on_bording.dart';
import 'package:finance/features/verfify_otp/verify_otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoutesGenerator {
  static GoRouter mainRouter = GoRouter(
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text("No Screens Here"))),
    initialLocation: AppRoutes.onBording,

    routes: [
      GoRoute(
        path: AppRoutes.onBording,
        name: AppRoutes.onBording,
        builder: (context, state) => const OnBording(),
      ),
      GoRoute(
        path: AppRoutes.LoginScreen,
        name: AppRoutes.LoginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.RegisterScreen,
        name: AppRoutes.RegisterScreen,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.ForgetPassword,
        name: AppRoutes.ForgetPassword,
        builder: (context, state) => const ForgetPassword(),
      ),
      GoRoute(
        path: AppRoutes.CreateNewPassword,
        name: AppRoutes.CreateNewPassword,
        builder: (context, state) => const CreateNewPassword(),
      ),
      GoRoute(
        path: AppRoutes.ChangedPassword,
        name: AppRoutes.ChangedPassword,
        builder: (context, state) => const ChangedPassword(),
      ),
      GoRoute(
        path: AppRoutes.VerifyOtpScreen,
        name: AppRoutes.VerifyOtpScreen,
        builder: (context, state) => const VerifyOtpScreen(),
      ),
      GoRoute(
        path: AppRoutes.MainScreen,
        name: AppRoutes.MainScreen,
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: AppRoutes.HomeScreen,
        name: AppRoutes.HomeScreen,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
