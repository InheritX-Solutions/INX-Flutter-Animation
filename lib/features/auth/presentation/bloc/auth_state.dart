part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, authenticated, error }

class AuthState extends Equatable {
  final int currentPage;
  final AuthStatus status;
  final String? errorMessage;

  const AuthState({
    this.currentPage = 0,
    this.status = AuthStatus.initial,
    this.errorMessage,
  });

  AuthState copyWith({
    int? currentPage,
    AuthStatus? status,
    String? errorMessage,
  }) {
    return AuthState(
      currentPage: currentPage ?? this.currentPage,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [currentPage, status, errorMessage];
}
