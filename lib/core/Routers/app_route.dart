import 'package:bookia/core/Routers/route.dart';
import 'package:bookia/features/Book%20Details/page/bookdetails.dart';
import 'package:bookia/features/ForgotPassword/cubit/forgetpass_cubit.dart';
import 'package:bookia/features/Otp/cubit/otp_cubit.dart';
import 'package:bookia/features/auth/Cubit/auth_cubit.dart';
import 'package:bookia/features/CreatePassword/create_new_password.dart';
import 'package:bookia/features/ForgotPassword/page/forgot_password.dart';
import 'package:bookia/features/Otp/page/otp_verification.dart';
import 'package:bookia/features/auth/presentation/login/page/login.dart';
import 'package:bookia/features/auth/presentation/register/page/register.dart';
import 'package:bookia/features/home/data/model/bestseller_respons/product.dart';
import 'package:bookia/features/splash/cubit/splash_cubit.dart';
import 'package:bookia/features/splash/page/splach.dart';
import 'package:bookia/features/splash/page/welcom.dart';
import 'package:bookia/main/bottom_navegat.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class Routers {
  static final routes = GoRouter(
    initialLocation: RouteName.splach,
    routes: [
      //🔴splach
      GoRoute(
        path: RouteName.splach,
        builder: (context, state) => BlocProvider(
          create: (context) => SplashCubit()..getProfile(),
          child: Splach(),
        ),
      ),
      //🔴welcom
      GoRoute(path: RouteName.welcome, builder: (context, state) => Welcom()),
      //login
      GoRoute(
        path: RouteName.login,
        builder: (context, state) =>
            BlocProvider(create: (context) => AuthCubit(), child: Login()),
      ),
      //🔴register
      GoRoute(
        path: RouteName.register,
        builder: (context, state) =>
            BlocProvider(create: (context) => AuthCubit(), child: Register()),
      ),
      //🔴creatpassword
      GoRoute(
        path: RouteName.creatpassword,
        builder: (context, state) => CreateNewPassword(),
      ),
      //🔴forgetpassword
      GoRoute(
        path: RouteName.forgotpassword,
        builder: (context, state) => BlocProvider(
          create: (context) => ForgetpassCubit(),
          child: ForgotPassword(),
        ),
      ),
      //🔴otp
      GoRoute(
        path: RouteName.otp,
        builder: (context, state) {
          final email = state.extra as String;
          return BlocProvider(
            create: (context) => OtpCubit(),
            child: OTP(emailControl: email),
          );
        },
      ),
      //🔴main
      GoRoute(
        path: RouteName.main,
        builder: (context, state) => BottomNavegat(),
      ),
      GoRoute(
        path: RouteName.bookDetals,
        builder: (context, state) =>
            Bookdetails(product: state.extra as Product),
      ),
    ],
  );
}
