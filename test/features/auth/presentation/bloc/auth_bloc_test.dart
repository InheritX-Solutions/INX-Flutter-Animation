import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inheritx_animations_showcase/features/auth/presentation/bloc/auth_bloc.dart';

void main() {
  group('AuthBloc', () {
    late AuthBloc authBloc;

    setUp(() {
      authBloc = AuthBloc();
    });

    tearDown(() {
      authBloc.close();
    });

    test('initial state is correct', () {
      expect(authBloc.state, const AuthState());
    });

    blocTest<AuthBloc, AuthState>(
      'emits new page index when AuthTogglePageEvent is added',
      build: () => authBloc,
      act: (bloc) => bloc.add(const AuthTogglePageEvent(1)),
      expect: () => [
        const AuthState(currentPage: 1),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [loading, authenticated] when AuthSignInSubmitted is successful',
      build: () => authBloc,
      act: (bloc) => bloc.add(const AuthSignInSubmitted(email: "test@inheritx.com", password: "password")),
      wait: const Duration(seconds: 3),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(status: AuthStatus.authenticated),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [loading, error] when AuthSignInSubmitted fails',
      build: () => authBloc,
      act: (bloc) => bloc.add(const AuthSignInSubmitted(email: "error@inheritx.com", password: "password")),
      wait: const Duration(seconds: 3),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(
          status: AuthStatus.error, 
          errorMessage: "Invalid credentials. Please try again.",
        ),
      ],
    );
  });
}
