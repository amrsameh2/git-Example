part of 'sign_in_cubit.dart';

@immutable
sealed class SignInState {}

final class SignInInitial extends SignInState {}

final class SigninLoading extends SignInState {}

final class SignInSuccess extends SignInState {
  final Userentity userentity;

  SignInSuccess({required this.userentity});
}

final class SigninFailture extends SignInState {
  final String message;

  SigninFailture({required this.message});
}
