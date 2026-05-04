import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:inheritx_animations_showcase/core/utils/logger_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<AuthTogglePageEvent>(_onTogglePage);
    on<AuthSignInSubmitted>(_onSignIn);
    on<AuthSignUpSubmitted>(_onSignUp);
  }

  void _onTogglePage(AuthTogglePageEvent event, Emitter<AuthState> emit) {
    LoggerService.i("Switching to page: ${event.pageIndex}");
    emit(state.copyWith(currentPage: event.pageIndex, status: AuthStatus.initial));
  }

  Future<void> _onSignIn(AuthSignInSubmitted event, Emitter<AuthState> emit) async {
    LoggerService.i("Attempting Sign In for: ${event.email}");
    emit(state.copyWith(status: AuthStatus.loading));
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    if (event.email == "error@inheritx.com") {
      LoggerService.e("Sign In failed for: ${event.email}");
      emit(state.copyWith(status: AuthStatus.error, errorMessage: "Invalid credentials. Please try again."));
    } else {
      LoggerService.i("Sign In successful for: ${event.email}");
      emit(state.copyWith(status: AuthStatus.authenticated));
    }
  }

  Future<void> _onSignUp(AuthSignUpSubmitted event, Emitter<AuthState> emit) async {
    LoggerService.i("Attempting Sign Up for: ${event.email}");
    emit(state.copyWith(status: AuthStatus.loading));
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    LoggerService.i("Sign Up successful for: ${event.email}");
    emit(state.copyWith(status: AuthStatus.authenticated));
  }
}
