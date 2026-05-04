part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthTogglePageEvent extends AuthEvent {
  final int pageIndex;
  const AuthTogglePageEvent(this.pageIndex);

  @override
  List<Object?> get props => [pageIndex];
}

class AuthSignInSubmitted extends AuthEvent {
  final String email;
  final String password;

  const AuthSignInSubmitted({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class AuthSignUpSubmitted extends AuthEvent {
  final String email;
  final String password;
  final String name;

  const AuthSignUpSubmitted({
    required this.email,
    required this.password,
    required this.name,
  });

  @override
  List<Object?> get props => [email, password, name];
}
