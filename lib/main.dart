import 'package:ascendas_tech_task/pages/splash_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/repository/captcha_repo.dart';
import 'core/repository/register_repo.dart';
import 'core/services/api_service.dart';
import 'core/services/captcha_api.dart';
import 'core/services/registration_api.dart';

import 'feauture/bloc/captcha_bloc.dart';
import 'feauture/bloc/register_bloc.dart';
import 'feauture/event/captcha_event.dart';

import 'pages/loginpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();

    return MultiBlocProvider(
      providers: [
        /// ✅ Captcha Bloc
        BlocProvider(
          create: (_) => CaptchaBloc(
            CaptchaRepository(CaptchaApi(ApiService())),
          )..add(FetchCaptcha()),
        ),

        /// ✅ Registration Bloc (FIXED: 2 arguments)
        BlocProvider(
          create: (_) => RegistrationBloc(
            RegistrationRepository(
              RegistrationApi(apiService),
            ),
            CaptchaApi(ApiService()),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ecfile',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const splash_screen(),
      ),
    );
  }
}
