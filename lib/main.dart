import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/services/api.dart';
import 'package:health/feature/auth/data/models/register_patient_model.dart';
import 'package:health/feature/splash/presentation/views/splash_view.dart';
import 'package:http/http.dart' as dio;

import 'core/helper_functions/on_generate_routes.dart';
import 'core/services/shared_preferences_singleton.dart';
import 'feature/auth/presentation/cubit/auth_cubit_cubit.dart';
import 'feature/auth/presentation/views/sign_up_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  await Prefs.init();
  final api = ApiServices();

  // بيانات للتجربة (لازم تغيرهم كل مرة)
  final request = PatientRegisterRequest(
    registerStep: -1,
    code: -1,
    mobile: "01010346655",
    username: "mostafa12",
    password: "102030",
    fullnameEn: "ياسر محمد أحمد هزاع",
    //"fullnameEn": "",
    fullAddressAr: "الشريف شارع العدل",
    identityValue: "123456",
    //"IDENTITYTYPE":"",
    contractId: "1",
    birthDate: "1970-01-22",
    gender: 1,
    nationalityId: 63,
    job: "1",
    fullnameAr: 'ياسر محمد احمد هزاع',
  );

  try {
    final RegisterResponse response = await api.register(
      request,
    );
    print("✅ Success: ${response.success}");
    print("📩 Message: ${response.message}");
    print("🔢 Message Code: ${response.messageCode}");
  } catch (e) {
    print("❌ Error: $e");
  }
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
          initialRoute: SignUpView.routeName,
        ),
      ),
    );
  }
}
