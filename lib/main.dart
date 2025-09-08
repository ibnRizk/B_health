import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/helper_functions/on_generate_routes.dart';
import 'package:health/core/services/api.dart';
import 'package:health/core/services/shared_preferences_singleton.dart';
import 'package:health/feature/auth/presentation/cubit/auth_cubit_cubit.dart';

import 'package:health/feature/splash/presentation/views/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  await Prefs.init();

  runApp(const BHealth());
}

class BHealth extends StatelessWidget {
  const BHealth({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      designSize: const Size(360, 800),
      builder: (context, child) => BlocProvider(
        create: (context) => AuthCubit(ApiServices()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'stv',
            scaffoldBackgroundColor: Colors.white,
          ),

          onGenerateRoute: onGenerateRoute,
          initialRoute: SplashView.routeName,
        ),
      ),
    );
  }
}
