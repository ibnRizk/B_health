import 'package:bloc/bloc.dart';
import 'package:health/core/services/api.dart';
import 'package:meta/meta.dart';

import '../../data/models/patient_model.dart';

part 'auth_cubit_state.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit(this.apiServices) : super(AuthCubitInitial());
  final ApiServices apiServices;

  Future<void> login({
    required String identityValue,
    required String mobile,
  }) async {
    emit(AuthCubitLoading());
    try {
      final response = await apiServices.login(
        identityValue: identityValue,
        mobile: mobile,
      );
      emit(AuthCubitSuccess(response));
    } catch (e) {
      emit(AuthCubitError(e.toString()));
    }
  }
}
