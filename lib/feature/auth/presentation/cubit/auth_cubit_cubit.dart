import 'package:bloc/bloc.dart';
import 'package:health/core/services/api.dart';
import 'package:meta/meta.dart';

import '../../../../core/services/shared_preferences_singleton.dart';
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
      if (response.success) {
        await Prefs.setString(
          'userName',
          response.patient.userName,
        );
        await Prefs.setString(
          'mobile',
          response.patient.mobile,
        );
        await Prefs.setString(
          'identity',
          response.patient.identityValue,
        );
        await Prefs.setInt('code', response.patient.code);
        emit(AuthCubitSuccess(response));
      }
    } catch (e) {
      emit(AuthCubitError(e.toString()));
    }
  }
}
