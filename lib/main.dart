import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inheritx_animations_showcase/core/di/injection_container.dart' as di;
import 'package:inheritx_animations_showcase/core/theme/app_theme.dart';
import 'package:inheritx_animations_showcase/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:inheritx_animations_showcase/features/auth/presentation/pages/auth_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Inheritx Animations Showcase',
        theme: AppTheme.lightTheme,
        home: const AuthPage(),
      ),
    );
  }
}
