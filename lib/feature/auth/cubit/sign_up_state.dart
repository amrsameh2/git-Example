part of 'sign_up_cubit.dart';

@immutable
sealed class SignUpState {}

final class SignUpInitial extends SignUpState {}

final class signUpLoading extends SignUpState {}

final class signUpSuccess extends SignUpState {
  final Userentity userentety;
  signUpSuccess({required this.userentety});
}

final class signUpFailure extends SignUpState {
  final String message;
  signUpFailure({required this.message});
}
