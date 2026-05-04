import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:inheritx_animations_showcase/core/theme/app_theme.dart';
import 'package:inheritx_animations_showcase/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:inheritx_animations_showcase/features/auth/presentation/pages/signin_page.dart';
import 'package:inheritx_animations_showcase/features/auth/presentation/pages/signup_page.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/gallery_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.accentColor,
                  Colors.purpleAccent,
                ],
              ),
            ),
          ),
          
          // Floating Shapes for Glass Effect
          Positioned(
            top: -50,
            left: -50,
            child: _buildDecorativeCircle(200, Colors.white.withOpacity(0.1)),
          ),
          Positioned(
            bottom: 100,
            right: -30,
            child: _buildDecorativeCircle(150, Colors.white.withOpacity(0.1)),
          ),

          SafeArea(
            child: BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Welcome to Inheritx Solutions!')),
                  );
                  Future.delayed(const Duration(milliseconds: 500), () {
                    if (!mounted) return;
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const GalleryPage()),
                    );
                  });
                }
                if (state.status == AuthStatus.error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.errorMessage ?? 'An error occurred')),
                  );
                }
                _pageController.animateToPage(
                  state.currentPage,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOutCubic,
                );
              },
              builder: (context, state) {
                return Center(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Branding Logo/Header
                          Animate(
                            effects: const [FadeEffect(), ScaleEffect()],
                            child: const Column(
                              children: [
                                Icon(Icons.auto_awesome, size: 64, color: Colors.white),
                                SizedBox(height: 12),
                                Text(
                                  "INHERITX",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),

                          // Glassmorphic Card
                          GlassmorphicContainer(
                            width: double.infinity,
                            height: 600,
                            borderRadius: 24,
                            blur: 20,
                            alignment: Alignment.bottomCenter,
                            border: 2,
                            linearGradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white.withOpacity(0.1),
                                Colors.white.withOpacity(0.05),
                              ],
                            ),
                            borderGradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white.withOpacity(0.5),
                                Colors.white.withOpacity(0.2),
                              ],
                            ),
                            child: Column(
                              children: [
                                // Switcher
                                _buildToggle(context, state),
                                
                                // Form Pages
                                Expanded(
                                  child: PageView(
                                    controller: _pageController,
                                    onPageChanged: (index) {
                                      context.read<AuthBloc>().add(AuthTogglePageEvent(index));
                                    },
                                    children: const [
                                      SignInPage(),
                                      SignUpPage(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ).animate().slideY(begin: 0.2, end: 0, curve: Curves.easeOutCirc).fade(),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Global Loading Overlay
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state.status == AuthStatus.loading) {
                return Container(
                  color: Colors.black54,
                  child: const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildToggle(BuildContext context, AuthState state) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              alignment: state.currentPage == 0 ? Alignment.centerLeft : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white30),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.read<AuthBloc>().add(const AuthTogglePageEvent(0)),
                    child: Center(
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          color: state.currentPage == 0 ? Colors.white : Colors.white60,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.read<AuthBloc>().add(const AuthTogglePageEvent(1)),
                    child: Center(
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: state.currentPage == 1 ? Colors.white : Colors.white60,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDecorativeCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
