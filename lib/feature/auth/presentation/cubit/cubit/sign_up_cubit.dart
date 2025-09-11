import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health/core/services/api.dart';

import '../../../data/models/register_patient_model.dart';
import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final ApiServices apiServices;

  SignUpCubit(this.apiServices) : super(SignUpInitial());

  Future<void> signUp(SignUpRequest request) async {
    emit(SignUpLoading());
    try {
      final response = await apiServices.signUp(request);
      emit(SignUpSuccess(response));
      print("✅ Sign Up Response: ${response.toJson()}");
    } catch (e) {
      emit(SignUpError(e.toString()));
      print("❌ Sign Up Error: $e");
    }
  }
}
