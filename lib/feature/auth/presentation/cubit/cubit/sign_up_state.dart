import '../../../data/models/register_patient_model.dart';

abstract class SignUpState {}

class SignUpInitial extends SignUpState {}

class SignUpLoading extends SignUpState {}

class SignUpSuccess extends SignUpState {
  final SignUpResponse response;
  SignUpSuccess(this.response);
}

class SignUpError extends SignUpState {
  final String message;
  SignUpError(this.message);
}
