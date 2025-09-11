import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health/core/services/api.dart';
import 'package:health/feature/auth/presentation/cubit/cubit/sign_up_cubit.dart';

import 'widgets/sign_up_view_body.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});
  static const String routeName = 'signup';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(ApiServices()),
      child: SignUpViewBody(),
    );
  }
}
