import 'package:get_it/get_it.dart';
import 'package:inheritx_animations_showcase/features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Auth
  // Bloc
  sl.registerFactory(() => AuthBloc());

  // Repositories (if any)
  
  // Data sources (if any)

  // Core
  
  // External
}
