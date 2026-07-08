part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class LoginLoading extends LoginState {}

final class LoginSuccess extends LoginState {
  LoginSuccess({
    required this.customer,
    this.message,
  });

  final CustomerLoginData customer;
  final String? message;
}

final class LoginFailure extends LoginState {
  LoginFailure(this.message);

  final String message;
}
